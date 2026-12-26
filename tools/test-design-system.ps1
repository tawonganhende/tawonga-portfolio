$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$tokensPath = Join-Path $repoRoot 'design-system\tokens.json'
$tokens = Get-Content -Raw -Path $tokensPath | ConvertFrom-Json

function Assert-Equal($Actual, $Expected, [string]$Message) {
    if ($Actual -ne $Expected) { throw "$Message (expected '$Expected', got '$Actual')" }
}

function Get-RelativeLuminance([string]$Hex) {
    $value = $Hex.TrimStart('#')
    $channels = @(0, 2, 4 | ForEach-Object {
        $channel = [Convert]::ToInt32($value.Substring($_, 2), 16) / 255.0
        if ($channel -le 0.04045) { $channel / 12.92 } else { [Math]::Pow(($channel + 0.055) / 1.055, 2.4) }
    })
    return 0.2126 * $channels[0] + 0.7152 * $channels[1] + 0.0722 * $channels[2]
}

function Get-ContrastRatio([string]$Foreground, [string]$Background) {
    $a = Get-RelativeLuminance $Foreground
    $b = Get-RelativeLuminance $Background
    if ($a -lt $b) { $swap = $a; $a = $b; $b = $swap }
    return ($a + 0.05) / ($b + 0.05)
}

$requiredBrandColors = @{
    primary = '#123F8C'
    deep = '#0D2F73'
    accent = '#2F6FD3'
    paleHighlight = '#B7D0FF'
}
foreach ($name in $requiredBrandColors.Keys) {
    Assert-Equal $tokens.colors.brand.$name $requiredBrandColors[$name] "Brand color $name changed"
}
Assert-Equal $tokens.version '0.1.0' 'Production token version changed unexpectedly'
Assert-Equal $tokens.approval.approved.Count 12 'Approval metadata is incomplete'

$requiredThemes = @('light', 'dark')
foreach ($themeName in $requiredThemes) {
    $theme = $tokens.themes.$themeName.color
    foreach ($role in @('background', 'surface', 'primary', 'onPrimary', 'text', 'textSecondary', 'border', 'controlBorder', 'disabledText', 'disabledSurface', 'success', 'onSuccess', 'successContainer', 'onSuccessContainer', 'warning', 'onWarning', 'warningContainer', 'onWarningContainer', 'error', 'onError', 'errorContainer', 'onErrorContainer', 'info', 'onInfo', 'infoContainer', 'onInfoContainer')) {
        if (-not $theme.$role) { throw "Missing $themeName theme color role: $role" }
        if ([string]$theme.$role -notmatch '^#[0-9A-Fa-f]{6}$') { throw "Invalid HEX value at themes.$themeName.color.$role" }
    }
}

foreach ($themeName in $requiredThemes) {
    $theme = $tokens.themes.$themeName.color
    foreach ($pair in @(
        @('text', 'background'),
        @('text', 'tableRowSelected'),
        @('textSecondary', 'background'),
        @('textSecondary', 'surfaceSubtle'),
        @('disabledText', 'disabledSurface'),
        @('onPrimary', 'primary'),
        @('onPrimaryContainer', 'primaryContainer'),
        @('onSecondary', 'secondary'),
        @('onAccent', 'accent'),
        @('onSuccess', 'success'),
        @('onWarning', 'warning'),
        @('onError', 'error'),
        @('onInfo', 'info'),
        @('onSuccessContainer', 'successContainer'),
        @('onWarningContainer', 'warningContainer'),
        @('onErrorContainer', 'errorContainer'),
        @('onInfoContainer', 'infoContainer')
    )) {
        $ratio = Get-ContrastRatio $theme.($pair[0]) $theme.($pair[1])
        if ($ratio -lt 4.5) {
            throw "$themeName contrast fails 4.5:1 for $($pair[0]) on $($pair[1]) ($([Math]::Round($ratio, 2)):1)"
        }
    }
    if ((Get-ContrastRatio $theme.controlBorder $theme.surface) -lt 3) {
        throw "$themeName control border is below 3:1 against its surface"
    }
    foreach ($series in 1..5) {
        if ((Get-ContrastRatio $theme.("chartSeries$series") $theme.background) -lt 3) {
            throw "$themeName chart series $series is below 3:1 against the chart surface"
        }
    }
}

$generator = Join-Path $PSScriptRoot 'generate-design-tokens.ps1'
& $generator -Check
Write-Output 'Token structure, approved brand colors, theme roles, text/status/control/chart contrast and generated outputs passed.'
