# Run in native Windows PowerShell inside a disposable WinArm instance.
[CmdletBinding(SupportsShouldProcess)]
param(
    [ValidateSet('Status', 'Expand', 'Effects')]
    [string]$Trial = 'Status'
)

$ErrorActionPreference = 'Stop'
if ($env:PROCESSOR_ARCHITECTURE -ne 'ARM64') {
    throw 'Use native ARM64 PowerShell in the Windows guest.'
}
$disk = Get-Partition -DriveLetter C | Get-Disk
if ("$($disk.SerialNumber)".Trim() -ne 'WINARMOS') {
    throw 'Expected the WinArm OS disk on C:.'
}

function Invoke-Compact([string]$Mode) {
    & "$env:SystemRoot\System32\compact.exe" "/CompactOS:$Mode"
    if ($LASTEXITCODE -ne 0) { throw "CompactOS $Mode failed ($LASTEXITCODE)." }
}

$settings = @(
    @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize'
       Name = 'EnableTransparency'; Type = 'DWord'; Value = 0 }
    @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
       Name = 'TaskbarAnimations'; Type = 'DWord'; Value = 0 }
    @{ Path = 'HKCU:\Control Panel\Desktop\WindowMetrics'
       Name = 'MinAnimate'; Type = 'String'; Value = '0' }
)

if ($Trial -eq 'Expand' -and $PSCmdlet.ShouldProcess('WinArm C:', 'Expand CompactOS files')) {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = [Security.Principal.WindowsPrincipal]::new($identity)
    if (!$principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        throw 'Run Expand as administrator.'
    }
    $drive = [IO.DriveInfo]::new('C')
    if ($drive.AvailableFreeSpace -lt 12GB) { throw 'Keep at least 12 GiB free on guest C:.' }
    $before = $drive.AvailableFreeSpace
    Invoke-Compact never
    Write-Output "Guest space consumed (bytes): $($before - $drive.AvailableFreeSpace)"
}
if ($Trial -eq 'Effects' -and $PSCmdlet.ShouldProcess('Current user', 'Reduce desktop effects')) {
    foreach ($setting in $settings) {
        if (!(Test-Path -LiteralPath $setting.Path)) {
            New-Item -Path $setting.Path -Force | Out-Null
        }
        New-ItemProperty -LiteralPath $setting.Path -Name $setting.Name -PropertyType $setting.Type -Value $setting.Value -Force | Out-Null
    }
    Write-Output 'Sign in again to apply the desktop settings.'
}
Invoke-Compact query
foreach ($setting in $settings) {
    $key = Get-ItemProperty -LiteralPath $setting.Path -ErrorAction SilentlyContinue
    $value = $key.($setting.Name)
    Write-Output "$($setting.Name) = $value"
}
