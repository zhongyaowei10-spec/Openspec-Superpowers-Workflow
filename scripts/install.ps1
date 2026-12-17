#requires -Version 5.1
[CmdletBinding(SupportsShouldProcess)]
param([string]$SkillsRoot = (Join-Path $HOME '.agents\skills'))

$ErrorActionPreference = 'Stop'
$source = Join-Path (Split-Path -Parent $PSScriptRoot) 'skills'
$folders = @(Get-ChildItem -LiteralPath $source -Directory |
    Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf })
if (!$folders.Count) { throw 'No skills found.' }
$pending = @()
foreach ($folder in $folders) {
    $path = Join-Path $SkillsRoot $folder.Name
    if (Test-Path -LiteralPath $path) {
        $item = Get-Item -LiteralPath $path -Force
        if ($item.LinkType -eq 'Junction' -and $item.Target -contains $folder.FullName) {
            Write-Output "Already linked: $path"
            continue
        }
        throw "Existing path: $path. Compare and back it up outside the skills directory before installing."
    }
    $pending += $folder
}
if ($pending.Count -and !(Test-Path -LiteralPath $SkillsRoot)) {
    if ($PSCmdlet.ShouldProcess($SkillsRoot, 'Create skills directory')) {
        New-Item -ItemType Directory -Path $SkillsRoot -Force | Out-Null
    }
}
foreach ($folder in $pending) {
    $path = Join-Path $SkillsRoot $folder.Name
    if ($PSCmdlet.ShouldProcess($path, "Link to $($folder.FullName)")) {
        New-Item -ItemType Junction -Path $path -Target $folder.FullName | Out-Null
        Write-Output "Linked: $path"
    }
}
