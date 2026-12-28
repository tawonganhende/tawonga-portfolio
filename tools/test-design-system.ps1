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

function Assert-Contrast([string]$Theme, [string]$Role, [string]$Foreground, [string]$Background, [double]$Minimum) {
    if ([string]$Foreground -notmatch '^#[0-9A-Fa-f]{6}$' -or [string]$Background -notmatch '^#[0-9A-Fa-f]{6}$') {
        throw "$Theme $Role contains an invalid HEX color"
    }
    $ratio = Get-ContrastRatio $Foreground $Background
    if ($ratio -lt $Minimum) {
        throw "$Theme $Role fails $Minimum`:1 contrast ($([Math]::Round($ratio, 2)):1; $Foreground on $Background)"
    }
    Write-Output ("{0} {1}: {2}:1 ({3} on {4})" -f $Theme, $Role, [Math]::Round($ratio, 2), $Foreground, $Background)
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
Assert-Equal $tokens.version '0.2.0' 'Production token version changed unexpectedly'
Assert-Equal $tokens.approval.approved.Count 24 'Approved token metadata is incomplete'
Assert-Equal $tokens.approval.proposed.Count 0 'Released tokens must not remain proposed'
Assert-Equal $tokens.interaction.targetMinimum 48 'Minimum touch target must remain 48 logical pixels'
Assert-Equal $tokens.colors.status.success.darkContainer $tokens.themes.dark.color.successContainer 'Dark success container is inconsistent'
Assert-Equal $tokens.colors.status.warning.darkContainer $tokens.themes.dark.color.warningContainer 'Dark warning container is inconsistent'
Assert-Equal $tokens.colors.status.error.darkContainer $tokens.themes.dark.color.errorContainer 'Dark error container is inconsistent'
Assert-Equal $tokens.colors.status.info.darkContainer $tokens.themes.dark.color.infoContainer 'Dark info container is inconsistent'

$requiredThemes = @('light', 'dark')
foreach ($themeName in $requiredThemes) {
    $theme = $tokens.themes.$themeName.color
    foreach ($role in @('background', 'surface', 'primary', 'onPrimary', 'text', 'textSecondary', 'border', 'controlBorder', 'disabledText', 'disabledSurface', 'success', 'onSuccess', 'successContainer', 'onSuccessContainer', 'warning', 'onWarning', 'warningContainer', 'onWarningContainer', 'error', 'onError', 'errorContainer', 'onErrorContainer', 'info', 'onInfo', 'infoContainer', 'onInfoContainer', 'navigationBackground', 'navigationIndicator', 'navigationSelectedForeground', 'navigationUnselectedForeground', 'metricCanvas', 'metricSurface', 'metricBorder', 'chartBackground')) {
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
        Assert-Contrast $themeName "$($pair[0]) on $($pair[1])" $theme.($pair[0]) $theme.($pair[1]) 4.5
    }
    Assert-Contrast $themeName 'control border' $theme.controlBorder $theme.surface 3
    Assert-Contrast $themeName 'selected navigation icon on indicator' $theme.navigationSelectedForeground $theme.navigationIndicator 3
    Assert-Contrast $themeName 'selected navigation label on bar background' $theme.navigationSelectedForeground $theme.navigationBackground 4.5
    Assert-Contrast $themeName 'unselected navigation icon and label' $theme.navigationUnselectedForeground $theme.navigationBackground 4.5
    Assert-Contrast $themeName 'metric value' $theme.text $theme.metricSurface 4.5
    Assert-Contrast $themeName 'metric label on card' $theme.textSecondary $theme.metricSurface 4.5
    Assert-Contrast $themeName 'metric label on canvas' $theme.textSecondary $theme.metricCanvas 4.5
    Assert-Contrast $themeName 'chart labels' $theme.text $theme.chartBackground 4.5
    Assert-Contrast $themeName 'chart axis labels' $theme.textSecondary $theme.chartBackground 4.5
    $singleSeries = $tokens.colors.chart.singleSeries.$themeName
    Assert-Contrast $themeName 'single-series mark' $singleSeries $theme.chartBackground 3
    foreach ($paletteName in @('categorical', 'sequential')) {
        $palette = $tokens.colors.chart.$paletteName.$themeName
        if ($palette.Count -ne 5) { throw "$themeName $paletteName chart palette must contain five colors" }
        for ($index = 0; $index -lt $palette.Count; $index++) {
            Assert-Contrast $themeName "$paletteName chart mark $($index + 1)" $palette[$index] $theme.chartBackground 3
        }
    }
}

$generator = Join-Path $PSScriptRoot 'generate-design-tokens.ps1'
& $generator -Check
Write-Output 'Token structure, approved brand colors, theme roles, text/status/control/chart contrast and generated outputs passed.'
