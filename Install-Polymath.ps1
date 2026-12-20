[CmdletBinding()]
param([ValidateSet('All','Codex','Claude','Gemini')][string]$Target='All',
      [string]$InstallRoot=$HOME)
$ErrorActionPreference='Stop'
$targets = if ($Target -eq 'All') { @('Codex','Claude') } else { @($Target) }
$locations = @{Codex='.agents';Claude='.claude';Gemini='.gemini'}
foreach ($platform in $targets) {
    $zip = Join-Path $PSScriptRoot "Polymath-$platform-v0.6.zip"
    $path = Join-Path $InstallRoot ($locations[$platform] + '/skills/polymath')
    $expected = switch ($platform) {
        'Codex' { '0BAD72398E7815AF6AF00EE2B8B46A13C4C2299A77F09B02EE7F5CD4E2B8CF6F' }
        'Claude' { '18680D01EAF8790E781623E6B05299A876E0158D1597C29B107B7A909BE018F0' }
        'Gemini' { 'F4CC7583A1B29B49173EFD442283512AFDEEA84956E02A42293EE2623E350F2C' }
    }
    if ((Get-FileHash -LiteralPath $zip).Hash -ne $expected) { throw "Unexpected archive for $platform" }
    if (Test-Path -LiteralPath $path) {
        Write-Warning "Already present, leaving untouched $path"
        continue
    }
    Expand-Archive -LiteralPath $zip -DestinationPath (Split-Path -Parent $path)
    if (!(Test-Path -LiteralPath (Join-Path $path 'SKILL.md'))) { throw "Missing skill in $path" }
    Write-Output "Installed $path"
}

