# Installs the sdp-* skills on Windows.
param(
  [switch]$User,
  [string]$Project,
  [switch]$Force
)
$ErrorActionPreference = 'Stop'

if ($User -and -not $Project) {
  $target = Join-Path (Join-Path $env:USERPROFILE '.claude') 'skills'
} elseif ($Project -and -not $User) {
  if (-not (Test-Path -LiteralPath $Project -PathType Container)) {
    Write-Host "Project folder not found: $Project"
    exit 1
  }
  $target = Join-Path (Join-Path $Project '.claude') 'skills'
} else {
  Write-Host 'Usage: .\install.ps1 -User [-Force]'
  Write-Host '       .\install.ps1 -Project <folder> [-Force]'
  exit 1
}

$source = Join-Path $PSScriptRoot 'skills'
$skills = Get-ChildItem -LiteralPath $source -Directory | Where-Object { $_.Name -like 'sdp-*' }

if (-not $Force) {
  foreach ($skill in $skills) {
    $dest = Join-Path $target $skill.Name
    if (Test-Path -LiteralPath $dest) {
      Write-Host "$dest already exists. Nothing was changed."
      Write-Host 'Add -Force to replace the sdp-* skills.'
      exit 1
    }
  }
}

New-Item -ItemType Directory -Path $target -Force | Out-Null
foreach ($skill in $skills) {
  $dest = Join-Path $target $skill.Name
  if (Test-Path -LiteralPath $dest) { Remove-Item -LiteralPath $dest -Recurse -Force }
  Copy-Item -LiteralPath $skill.FullName -Destination $dest -Recurse
  Write-Host "Installed $($skill.Name)"
}
Write-Host "Done: $target"
