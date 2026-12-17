# Arena-Uninstall-Audit.ps1
# Read-only inventory for Windows PowerShell 5.1 / PowerShell 7 on Windows.
# No deletion, installation, service changes, registry writes or network access.
# Candidate matches are not proof of installation or ownership.
# Run before and after the official uninstaller. Keep output private.

if ($env:OS -ne 'Windows_NT') {
    Write-Warning 'This audit is intended for Windows only.'
    return
}

function Section([string]$Title) {
    Write-Host "`n=== $Title ===" -ForegroundColor Cyan
}

$keys = @(
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
    'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
    'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
    'HKCU:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
)
$products = @(Get-ItemProperty -Path $keys -ErrorAction SilentlyContinue |
    Where-Object { $_.DisplayName })

Section 'Matching Arena entries'
$arena = @($products | Where-Object { $_.DisplayName -match 'Arena' })
if ($arena.Count) {
    $arena | Select-Object DisplayName, DisplayVersion, Publisher, InstallLocation |
        Format-Table -AutoSize -Wrap
} else { Write-Host 'NOT FOUND: No matching Arena entries returned from accessible registry paths.' }

Section 'Other component candidates - do NOT remove automatically'
$components = @($products | Where-Object {
    $_.DisplayName -match 'FactoryTalk|Rockwell|Crystal Reports|SQL Server Compact|Visual C\+\+|Sentinel|CodeMeter|FLEXnet' -and
    $_.DisplayName -notmatch 'Arena'
})
if ($components.Count) {
    $components | Select-Object DisplayName, DisplayVersion, Publisher |
        Sort-Object DisplayName | Format-Table -AutoSize -Wrap
} else { Write-Host 'NOT FOUND: No related component names returned from accessible registry paths.' }

Section 'Matching processes'
$processes = @(Get-Process -ErrorAction SilentlyContinue |
    Where-Object { $_.ProcessName -match '^Arena($|[0-9_.-])' })
if ($processes.Count) {
    $processes | Select-Object ProcessName, Id, Path | Format-Table -AutoSize -Wrap
} else { Write-Host 'OK: No matching Arena processes are running.' }

Section 'Candidate directories - inspect contents before removing anything'
$roots = @(
    $env:ProgramFiles
    [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')
    $env:ProgramData
    $env:LOCALAPPDATA
    $env:APPDATA
    [Environment]::GetFolderPath('CommonDocuments')
) | Where-Object { $_ } | Sort-Object -Unique
$paths = @(foreach ($root in $roots) {
    Join-Path $root 'Rockwell Software\Arena'
    Join-Path $root 'Rockwell Automation\Arena'
    Join-Path $root 'Arena'
})
$paths += 'C:\RA\17.00.01.10_x64\17.00.01.10_x64\MediaImage'
$existing = @($paths | Sort-Object -Unique |
    Where-Object { Test-Path -LiteralPath $_ })
if ($existing.Count) { $existing | ForEach-Object { Write-Host $_ } }
else { Write-Host 'NOT FOUND: No candidate folders found in accessible checked locations.' }

Section 'Matching Start menu and desktop shortcuts'
$places = @(
    [Environment]::GetFolderPath('DesktopDirectory')
    [Environment]::GetFolderPath('CommonDesktopDirectory')
    [Environment]::GetFolderPath('Programs')
    [Environment]::GetFolderPath('CommonPrograms')
) | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Sort-Object -Unique
$shortcuts = @(foreach ($place in $places) {
    Get-ChildItem -LiteralPath $place -Filter '*.lnk' -File -Recurse -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -match 'Arena' } | Select-Object -ExpandProperty FullName
})
if ($shortcuts.Count) { $shortcuts | Sort-Object -Unique }
else { Write-Host 'NOT FOUND: No matching shortcuts found in accessible checked locations.' }

Section 'Candidate vendor registry subkeys'
$vendorKeys = @(
    'HKCU:\Software\Rockwell Software'
    'HKCU:\Software\Rockwell Automation'
    'HKLM:\SOFTWARE\Rockwell Software'
    'HKLM:\SOFTWARE\Rockwell Automation'
    'HKLM:\SOFTWARE\WOW6432Node\Rockwell Software'
    'HKLM:\SOFTWARE\WOW6432Node\Rockwell Automation'
)
$registryMatches = @(foreach ($key in $vendorKeys) {
    if (Test-Path -LiteralPath $key) {
        Get-ChildItem -LiteralPath $key -ErrorAction SilentlyContinue |
            Where-Object { $_.PSChildName -match 'Arena' } |
            Select-Object -ExpandProperty Name
    }
})
if ($registryMatches.Count) { $registryMatches }
else { Write-Host 'NOT FOUND: No matching direct subkeys found in accessible checked locations.' }

Section 'Service candidates - shared services may remain'
try {
    $services = @(Get-CimInstance Win32_Service -ErrorAction Stop |
        Where-Object {
            $_.DisplayName -match 'Arena|FactoryTalk|Rockwell|FLEXnet|Sentinel|CodeMeter' -or
            $_.PathName -match 'Rockwell'
        })
    if ($services.Count) {
        $services | Select-Object Name, DisplayName, State, PathName |
            Format-Table -AutoSize -Wrap
    } else { Write-Host 'NOT FOUND: No matching services found.' }
} catch {
    Write-Warning "CHECK INCOMPLETE: $($_.Exception.Message)"
}

Section 'Arena.exe on PATH'
$exe = @(Get-Command Arena.exe -CommandType Application -All -ErrorAction SilentlyContinue)
if ($exe.Count -gt 0) { $exe | Select-Object -ExpandProperty Path } else { Write-Host 'NOT FOUND: Arena.exe not found through PATH lookup.' }

Section 'Audit complete'
Write-Host 'No changes were made. Review all matches manually.'
Write-Host 'Absence of matches is not proof that every file or registry entry is gone.'
Write-Host 'The audit is limited to accessible paths and the current user/machine.'
