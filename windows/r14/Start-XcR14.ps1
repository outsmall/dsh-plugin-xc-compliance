[CmdletBinding()]
param(
 [string]$PluginDirectory,
 [string]$ProjectDirectory,
 [string]$CleanHome = (Join-Path $env:LOCALAPPDATA 'Xiaochu\Harness-R14'),
 [string]$Harness = 'dsh.cmd',
 [switch]$Start
)
$ErrorActionPreference='Stop'
function Confirm-XcFile([string]$Path,[string]$Expected) {
 $hasher=[System.Security.Cryptography.SHA256]::Create()
 try { $actual=[BitConverter]::ToString($hasher.ComputeHash([IO.File]::ReadAllBytes($Path))).Replace('-','').ToLowerInvariant() }
 finally { $hasher.Dispose() }
 if ($actual -ne $Expected) { throw "Unexpected package file: $Path" }
}
if ($MyInvocation.InvocationName -eq '.') { throw 'Run the script with &, not dot-sourcing.' }
if (!$ProjectDirectory) {$ProjectDirectory=Join-Path $PSScriptRoot 'project'}
$old=$env:DSH_HOME
$sourceHome=if ($old) {$old} else {Join-Path $env:USERPROFILE '.dsh'}
if (!$PluginDirectory) {
 $PluginDirectory=Join-Path $sourceHome 'profiles\web\node_modules\dsh-plugin-xc-compliance'
}
if (!(Test-Path -LiteralPath $PluginDirectory -PathType Container)) {throw 'Pinned plugin missing. See README.md or give -PluginDirectory.'}
$Harness=(Get-Command -Name $Harness -CommandType Application -ErrorAction Stop | Select-Object -First 1).Source
$pkg=(Get-Item -LiteralPath $PluginDirectory).FullName
$project=(Get-Item -LiteralPath $ProjectDirectory).FullName
$entry=Join-Path $pkg 'lib\index.js'
Confirm-XcFile $entry 'b7427c92d28799f35a42b9b3eb376756c60dd83ef3e05dc1a789c214df8f8a77'
Confirm-XcFile (Join-Path $pkg 'lib\contract.js') '55d05e5155bc0894bb6095b265e38323c2674adffea5bffe1567e12cee4233df'
Confirm-XcFile (Join-Path $pkg 'package.json') 'a89bc87087f0350a8ea098916491ee90ab4ea8c56407294884afa94f6bae5b08'
Confirm-XcFile (Join-Path $project '.dsh\skills\xc-eu-compliance\SKILL.md') '7e811dab8aa6b92909862f92372dabe98a67aecdf651ded0dec6897e467c1c35'
$modules=Split-Path -Parent $pkg
foreach ($dependency in @('@deepseek-ai\schemastery','@deepseek-ai\dsh-mcp-client')) {
 $meta=Join-Path $modules "$dependency\package.json"
 if (!(Test-Path -LiteralPath $meta -PathType Leaf)) {throw "Missing hoisted dependency: $dependency"}
 $required=if ($dependency -like '*schemastery') {'3.19.0'} else {'0.2.2-rc.5'}
 if ((ConvertFrom-Json -InputObject ([IO.File]::ReadAllText($meta))).version -ne $required) {throw "Unexpected dependency version: $dependency"}
}
if ($CleanHome -notmatch '^[a-zA-Z]:[\\/]') { throw 'Supply an absolute local path for the separate Harness home.' }
$root=[IO.Path]::GetFullPath($CleanHome)
foreach ($dir in @($project,$sourceHome,$pkg)) {
 $base=[IO.Path]::GetFullPath($dir).TrimEnd('\')+'\'
 if (($root.TrimEnd('\')+'\').StartsWith($base,[StringComparison]::OrdinalIgnoreCase)) {throw 'Use a separate home outside the project and plugin profile.'}
}
for ($dir=$root; $dir; $dir=Split-Path -Parent $dir) {
 if ((Test-Path -LiteralPath $dir) -and ((Get-Item -LiteralPath $dir -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw 'Use a local home without junctions.' }
}
$marker=Join-Path $root '.xc-r14-home'
if (Test-Path -LiteralPath $root) {
 if (!(Test-Path -LiteralPath $marker -PathType Leaf) -or [IO.File]::ReadAllText($marker) -ne 'xc-web-rc5-r14') { throw 'Choose a new, unused home path.' }
} else {
 [void][IO.Directory]::CreateDirectory($root)
 [IO.File]::WriteAllText($marker,'xc-web-rc5-r14')
}
if (Test-Path -LiteralPath (Join-Path $root 'profiles\web\node_modules')) {throw 'Do not install plugin dependencies inside this separate profile.'}
$oldAgents=$env:DSH_AGENTS_HOME
$patch=Join-Path $root ('xc-'+[Guid]::NewGuid().ToString('N')+'.yml')
Push-Location -LiteralPath $project
try {
 $env:DSH_HOME=$root
 $env:DSH_AGENTS_HOME=Join-Path $root 'agents'
 $v=& $Harness --version
 if ($LASTEXITCODE -ne 0 -or ($v -join ' ').Trim() -ne '0.2.2-rc.5') {throw 'Requires DeepSeek Harness 0.2.2-rc.5.'}
 $name=ConvertTo-Json -InputObject ($entry.Replace('\','/')) -Compress
 $overlay=@"
- insert:
    - id: xc-compliance-deepseek-isolated-rc5
      name: $name
      disabled: false
      config:
        enabled: true
        endpoint: https://agent.xiaochucompliance.com/agent-tools/mcp/deepseek
"@
 [IO.File]::WriteAllText($patch,$overlay,[Text.UTF8Encoding]::new($false))
 $tree=& $Harness --profile web --patch $patch --dump-config
 if ($LASTEXITCODE -ne 0 -or @($tree | Where-Object {$_ -match '^- id: xc-compliance-deepseek-isolated-rc5\s*$'}).Count -ne 1) {throw 'Profile check failed.'}
 Write-Output 'Project Skill R14 and plugin entry verified. No model test.'
 if ($Start) {
  & $Harness --profile web --patch $patch --host 127.0.0.1 --port 0 --no-open
  $rc=$LASTEXITCODE
  if ($rc -eq 130) {Write-Output 'Harness interrupted (130).'}
  if ($rc -ne 0) {exit $rc}
 }
} finally {
 Pop-Location
 $env:DSH_HOME=$old
 $env:DSH_AGENTS_HOME=$oldAgents
 if (Test-Path -LiteralPath $patch -PathType Leaf) {Remove-Item -LiteralPath $patch}
}
