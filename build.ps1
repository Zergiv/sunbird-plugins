<#
.SYNOPSIS
 Builds every plugin under plugins\ and writes dist\external.json.

 The catalog people add is Zergiv/sunbird-plugins. Sunbird reads
 releases/latest/download/external.json from that repo.
#>
[CmdletBinding()]
param([string]$WasmOpt = "")

$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$repo = "Zergiv/sunbird-plugins"
$dist = Join-Path $root "dist"
New-Item -ItemType Directory -Force $dist | Out-Null

function Write-Workspace([string]$pack, [string]$pluginRoot, [string]$name) {
   $crate = Join-Path $pack $name
   New-Item -ItemType Directory -Force $crate | Out-Null
   $manifest = (Get-Content -Raw (Join-Path $pluginRoot "Cargo.toml")) -replace "`r`n", "`n"
   $at = $manifest.IndexOf("[profile.release]")
   if ($at -lt 0) { throw "$name Cargo.toml has no [profile.release]" }
   $lib = (Join-Path $pluginRoot "src\lib.rs") -replace "\\", "/"
   $member = $manifest.Substring(0, $at).Replace("[lib]", "[lib]`npath = `"$lib`"")
   $workspace = "[workspace]`nmembers = [ `"$name`" ]`nresolver = `"3`"`n`n" + $manifest.Substring($at)
   [IO.File]::WriteAllText((Join-Path $crate "Cargo.toml"), $member)
   [IO.File]::WriteAllText((Join-Path $pack "Cargo.toml"), $workspace)
   $lock = Join-Path $pluginRoot "Cargo.lock"
   if (Test-Path $lock) {
      Copy-Item $lock (Join-Path $pack "Cargo.lock") -Force
   }
   return $crate
}

$oldPath = $env:Path
$oldTarget = $env:CARGO_TARGET_DIR
$index = @()
try {
   if ($WasmOpt) { $env:Path = "$WasmOpt;$env:Path" }
   foreach ($tool in "plugin-pack", "wasm-opt") {
      if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
         throw "$tool isn't on PATH."
      }
   }

   $plugins = Get-ChildItem (Join-Path $root "plugins") -Directory
   foreach ($plugin in $plugins) {
      $name = $plugin.Name
      $pack = Join-Path $root "target\pack-$name"
      $crate = Write-Workspace $pack $plugin.FullName $name
      $env:CARGO_TARGET_DIR = Join-Path $root "target"
      & plugin-pack $crate --out $dist
      if ($LASTEXITCODE -ne 0) { throw "plugin-pack failed for $name (exit $LASTEXITCODE)" }

      $version = (Select-String -Path (Join-Path $plugin.FullName "Cargo.toml") -Pattern '^version\s*=\s*"([^"]+)"' | Select-Object -First 1).Matches[0].Groups[1].Value
      $description = (Select-String -Path (Join-Path $plugin.FullName "src\lib.rs") -Pattern 'description:\s*"([^"]+)"' | Select-Object -First 1).Matches[0].Groups[1].Value
      $wasm = Join-Path $dist "$name.wasm"
      $wasmVersioned = Join-Path $dist "$name-$version.wasm"
      Copy-Item $wasm $wasmVersioned -Force

      $tag = "v$version"
      $base = "https://github.com/$repo/releases/download/$tag"
      $index += [ordered]@{
         name = $name
         description = $description
         format = "wasm"
         url = "$base/$name-$version.wasm"
         sha256 = (Get-FileHash $wasmVersioned -Algorithm SHA256).Hash.ToLowerInvariant()
      }

      $jsSource = Join-Path $plugin.FullName "$name.js"
      if (Test-Path $jsSource) {
         $js = Join-Path $dist "$name-$version.js"
         Copy-Item $jsSource $js -Force
         $index += [ordered]@{
            name = "$name-js"
            description = "$description (JavaScript)"
            format = "js"
            url = "$base/$name-$version.js"
            sha256 = (Get-FileHash $js -Algorithm SHA256).Hash.ToLowerInvariant()
         }
      }
   }
} finally {
   $env:Path = $oldPath
   $env:CARGO_TARGET_DIR = $oldTarget
}

$json = ConvertTo-Json -InputObject @($index) -Depth 4
if ($index.Count -eq 1) {
   $json = ConvertTo-Json -InputObject @($index) -Depth 4
}
[IO.File]::WriteAllText((Join-Path $dist "external.json"), $json.Trim() + "`n")
Write-Host "Wrote dist\external.json ($($index.Count) entries)"
