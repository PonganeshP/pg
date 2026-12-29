$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
if (Test-Path 'themes/PaperMod/layouts') { Write-Host 'PaperMod is already present.'; exit 0 }
New-Item -ItemType Directory -Force themes | Out-Null
$temp = Join-Path ([System.IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
try {
  git init -q "$temp/PaperMod"
  if ($LASTEXITCODE -ne 0) { throw 'Theme setup failed.' }
  git -C "$temp/PaperMod" fetch --depth 1 https://github.com/adityatelange/hugo-PaperMod.git 2ede2cdb9cdbfffdf2419a40d238bc80dd87c227
  if ($LASTEXITCODE -ne 0) { throw 'Theme download failed.' }
  git -C "$temp/PaperMod" checkout --detach FETCH_HEAD
  if ($LASTEXITCODE -ne 0) { throw 'Theme download failed.' }
  Remove-Item "$temp/PaperMod/.git" -Recurse -Force
  if (!(Test-Path "$temp/PaperMod/LICENSE")) { throw 'Theme license missing.' }
  Move-Item "$temp/PaperMod" themes/PaperMod
} finally {
  if (Test-Path $temp) { Remove-Item $temp -Recurse -Force }
}
