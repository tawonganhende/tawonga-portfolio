[CmdletBinding()]
param(
    [switch]$Check
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$tokenPath = Join-Path $repoRoot 'design-system\tokens.json'
$cssPath = Join-Path $repoRoot 'design-system\web\tds-tokens.css'
$dartPath = Join-Path $repoRoot 'design-system\flutter\lib\src\tds_tokens.g.dart'
$tokens = Get-Content -Raw -Path $tokenPath | ConvertFrom-Json

function ConvertTo-KebabCase([string]$Value) {
    $Value = [regex]::Replace($Value, '([a-z0-9])([A-Z])', '$1-$2')
    return $Value.ToLowerInvariant()
}

function ConvertTo-DartName([string]$Value) {
    $normalized = ConvertTo-KebabCase $Value
    $parts = @($normalized -split '[^a-zA-Z0-9]+' | Where-Object { $_ })
    if ($parts.Count -eq 0) { return '' }
    $name = $parts[0].ToLowerInvariant()
    for ($i = 1; $i -lt $parts.Count; $i++) {
        $name += $parts[$i].Substring(0, 1).ToUpperInvariant() + $parts[$i].Substring(1)
    }
    if ($name -match '^\d') { $name = 'space' + $name }
    return $name
}

function Get-LeafEntries($Value, [string]$Prefix = '') {
    $entries = New-Object System.Collections.Generic.List[object]
    if ($null -eq $Value) { return $entries }
    if ($Value -is [System.Management.Automation.PSCustomObject]) {
        foreach ($property in $Value.PSObject.Properties) {
            $childPath = if ($Prefix) { "$Prefix.$($property.Name)" } else { $property.Name }
            foreach ($entry in (Get-LeafEntries $property.Value $childPath)) {
                $entries.Add($entry)
            }
        }
    }
    elseif ($Value -is [System.Array]) {
        for ($i = 0; $i -lt $Value.Count; $i++) {
            $childPath = "$Prefix.$i"
            foreach ($entry in (Get-LeafEntries $Value[$i] $childPath)) {
                $entries.Add($entry)
            }
        }
    }
    else {
        $entries.Add([PSCustomObject]@{ Path = $Prefix; Value = $Value })
    }
    return $entries
}

function Get-CssValue([string]$Path, $Value) {
    if ($Value -is [bool]) { return ([string]$Value).ToLowerInvariant() }
    if ($Path -match '^motion\.duration\.' -or $Path -match '^components\.(toast\.minimumDuration|skeleton\.duration)$') {
        return "$Value" + 'ms'
    }
    if ($Path -match '^(spacing|shape|layout|interaction)\.' -and $Value -is [ValueType] -and $Value -isnot [bool] -and $Path -notmatch '\.disabledOpacity$') {
        return "$Value" + 'px'
    }
    if ($Path -match '^components\.' -and $Value -is [ValueType] -and $Value -isnot [bool] -and $Path -notmatch '\.(elevation|[A-Za-z]*[Ff]ontWeight|maxColumns)$') {
        return "$Value" + 'px'
    }
    if ($Path -match '^typography\.role\..*\.(size)$') {
        $rem = [Math]::Round(([double]$Value / 16), 4)
        return "$rem" + 'rem'
    }
    return [string]$Value
}

function Add-CssChartThemeVariables($Lines, [string]$ThemeName) {
    $Lines.Add("    --tds-chart-single-series`: var(--tds-colors-chart-single-series-$ThemeName);")
    for ($index = 0; $index -lt $tokens.colors.chart.categorical.$ThemeName.Count; $index++) {
        $series = $index + 1
        $Lines.Add("    --tds-chart-categorical-$series`: var(--tds-colors-chart-categorical-$ThemeName-$index);")
        $Lines.Add("    --tds-chart-sequential-$series`: var(--tds-colors-chart-sequential-$ThemeName-$index);")
        $Lines.Add("    --tds-chart-series$series`: var(--tds-colors-chart-categorical-$ThemeName-$index);")
    }
}

function Get-DartValue($Value) {
    if ([string]$Value -match '^#[0-9A-Fa-f]{6}$') {
        return "Color(0xFF$(([string]$Value).Substring(1).ToUpperInvariant()))"
    }
    if ($Value -is [bool]) { return ([string]$Value).ToLowerInvariant() }
    if ($Value -is [string]) { return "'$(([string]$Value).Replace('\', '\\').Replace("'", "\'"))'" }
    return [string]$Value
}

function New-DartClass([string]$ClassName, $Entries, [string]$Prefix = '', [switch]$ColorEntries, [switch]$DoubleEntries, [switch]$IncludeStrings) {
    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add("abstract final class $ClassName {")
    foreach ($entry in $Entries) {
        $path = $entry.Path
        if ($Prefix) {
            if (-not $path.StartsWith("$Prefix.")) { continue }
            $path = $path.Substring($Prefix.Length + 1)
        }
        $name = ConvertTo-DartName $path
        if (-not $name -or $entry.Value -is [System.Array] -or $entry.Value -is [System.Management.Automation.PSCustomObject]) { continue }
        if ($ColorEntries -and [string]$entry.Value -notmatch '^#[0-9A-Fa-f]{6}$') { continue }
        if (-not $ColorEntries -and $entry.Value -isnot [ValueType] -and -not ($IncludeStrings -and $entry.Value -is [string])) { continue }
        $keepInteger = $entry.Path -match '(^|\.)([A-Za-z]*[Ww]eight|maxColumns)$'
        $type = if ([string]$entry.Value -match '^#[0-9A-Fa-f]{6}$') { 'Color' } elseif ($entry.Value -is [bool]) { 'bool' } elseif ($DoubleEntries -and -not $keepInteger -and $entry.Value -is [ValueType]) { 'double' } elseif ($entry.Value -is [int] -or $entry.Value -is [long]) { 'int' } else { 'double' }
        if ($IncludeStrings -and $entry.Value -is [string] -and [string]$entry.Value -notmatch '^#[0-9A-Fa-f]{6}$') { $type = 'String' }
        $value = Get-DartValue $entry.Value
        if ($DoubleEntries -and -not $keepInteger -and $entry.Value -is [ValueType] -and $entry.Value -isnot [bool] -and [string]$entry.Value -notmatch '\.') { $value = "$value.0" }
        $lines.Add("  static const $type $name = $value;")
    }
    $lines.Add('}')
    return $lines
}

$cssLines = New-Object System.Collections.Generic.List[string]
$cssLines.Add('/* Generated from design-system/tokens.json. Do not edit by hand. */')
$cssLines.Add(':root {')
foreach ($section in @('colors', 'typography', 'spacing', 'shape', 'elevation', 'motion', 'layout', 'interaction', 'components')) {
    $entries = Get-LeafEntries $tokens.$section $section
    foreach ($entry in $entries) {
        $name = ConvertTo-KebabCase $entry.Path.Replace('.', '-')
        $cssLines.Add("--tds-$name`: $(Get-CssValue $entry.Path $entry.Value);")
    }
}
for ($i = 0; $i -lt $tokens.colors.chart.categorical.light.Count; $i++) {
    $cssLines.Add("--tds-colors-chart-light-series-$i`: var(--tds-colors-chart-categorical-light-$i);")
    $cssLines.Add("--tds-colors-chart-dark-series-$i`: var(--tds-colors-chart-categorical-dark-$i);")
}
$cssLines.Add('}')

foreach ($themeName in @('light', 'dark')) {
    $selector = if ($themeName -eq 'light') { ':root, [data-tds-theme="light"]' } else { '[data-tds-theme="dark"], .tds-theme-dark' }
    $cssLines.Add('')
    $cssLines.Add("$selector {")
    foreach ($entry in (Get-LeafEntries $tokens.themes.$themeName.color "theme.$themeName.color")) {
        $name = ConvertTo-KebabCase $entry.Path.Substring("theme.$themeName.color.".Length)
        $cssLines.Add("  --tds-$name`: $($entry.Value);")
    }
    $cssLines.Add("  --tds-chart-single-series`: var(--tds-colors-chart-single-series-$themeName);")
    for ($i = 0; $i -lt $tokens.colors.chart.categorical.$themeName.Count; $i++) {
        $series = $i + 1
        $cssLines.Add("  --tds-chart-categorical-$series`: var(--tds-colors-chart-categorical-$themeName-$i);")
        $cssLines.Add("  --tds-chart-sequential-$series`: var(--tds-colors-chart-sequential-$themeName-$i);")
        $cssLines.Add("  --tds-chart-series$series`: var(--tds-colors-chart-categorical-$themeName-$i);")
    }
    $cssLines.Add("  --tds-chart-semantic-neutral`: var(--tds-text-secondary);")
    foreach ($semantic in @('success', 'warning', 'error', 'info')) {
        $cssLines.Add("  --tds-chart-semantic-$semantic`: var(--tds-$semantic);")
    }
    $cssLines.Add('}')
}
$cssLines.Add('')
$cssLines.Add('@media (prefers-color-scheme: dark) {')
$cssLines.Add('  :root:not([data-tds-theme]), :root[data-tds-theme="system"] {')
foreach ($entry in (Get-LeafEntries $tokens.themes.dark.color 'theme.dark.color')) {
    $name = ConvertTo-KebabCase $entry.Path.Substring('theme.dark.color.'.Length)
    $cssLines.Add("    --tds-$name`: $($entry.Value);")
}
Add-CssChartThemeVariables $cssLines 'dark'
$cssLines.Add('  }')
$cssLines.Add('}')
$cssContent = ($cssLines -join [Environment]::NewLine) + [Environment]::NewLine

$dartLines = New-Object System.Collections.Generic.List[string]
$dartLines.Add('// Generated from design-system/tokens.json. Do not edit by hand.')
$dartLines.Add("import 'package:flutter/material.dart';")
$dartLines.Add('')
$allColorEntries = New-Object System.Collections.Generic.List[object]
foreach ($entry in (Get-LeafEntries $tokens.colors)) { $allColorEntries.Add($entry) }
$primitiveColorClass = New-Object System.Collections.Generic.List[string]
foreach ($line in (New-DartClass 'TdsPrimitiveColors' $allColorEntries -ColorEntries)) {
    $primitiveColorClass.Add([string]$line)
}
$primitiveColorClass.RemoveAt($primitiveColorClass.Count - 1)
for ($i = 0; $i -lt $tokens.colors.chart.categorical.light.Count; $i++) {
    $primitiveColorClass.Add("  static const Color chartLightSeries$i = chartCategoricalLight$i;")
    $primitiveColorClass.Add("  static const Color chartDarkSeries$i = chartCategoricalDark$i;")
}
$primitiveColorClass.Add('}')
foreach ($line in $primitiveColorClass) { $dartLines.Add([string]$line) }
$dartLines.Add('')
foreach ($themeName in @('light', 'dark')) {
    $entries = Get-LeafEntries $tokens.themes.$themeName.color
    $className = if ($themeName -eq 'light') { 'TdsLightColors' } else { 'TdsDarkColors' }
    $themeColorClass = New-Object System.Collections.Generic.List[string]
    foreach ($line in (New-DartClass $className $entries -ColorEntries)) {
        $themeColorClass.Add([string]$line)
    }
    $themeColorClass.RemoveAt($themeColorClass.Count - 1)
    $singleSeriesSource = if ($themeName -eq 'light') { 'Light' } else { 'Dark' }
    $themeColorClass.Add("  static const Color chartSingleSeries = TdsPrimitiveColors.chartSingleSeries$singleSeriesSource;")
    for ($i = 0; $i -lt $tokens.colors.chart.categorical.$themeName.Count; $i++) {
        $series = $i + 1
        $themeColorClass.Add("  static const Color chartCategorical$series = TdsPrimitiveColors.chartCategorical$($singleSeriesSource)$i;")
        $themeColorClass.Add("  static const Color chartSequential$series = TdsPrimitiveColors.chartSequential$($singleSeriesSource)$i;")
        $themeColorClass.Add("  static const Color chartSeries$series = chartCategorical$series;")
    }
    $themeColorClass.Add('}')
    foreach ($line in $themeColorClass) { $dartLines.Add([string]$line) }
    $dartLines.Add('')
}
foreach ($line in (New-DartClass 'TdsTypography' (Get-LeafEntries $tokens.typography) -DoubleEntries -IncludeStrings)) { $dartLines.Add([string]$line) }
$dartLines.Add('')
foreach ($section in @('spacing', 'shape', 'elevation', 'motion', 'layout', 'interaction', 'components')) {
    $className = 'Tds' + $section.Substring(0, 1).ToUpperInvariant() + $section.Substring(1)
    $asDouble = $section -in @('spacing', 'shape', 'elevation', 'layout', 'interaction', 'components')
    if ($asDouble) {
        foreach ($line in (New-DartClass $className (Get-LeafEntries $tokens.$section) -DoubleEntries)) { $dartLines.Add([string]$line) }
    }
    else {
        foreach ($line in (New-DartClass $className (Get-LeafEntries $tokens.$section))) { $dartLines.Add([string]$line) }
    }
    $dartLines.Add('')
}
$dartContent = ($dartLines -join [Environment]::NewLine).TrimEnd() + [Environment]::NewLine

if ($Check) {
    $mismatches = @()
    if (-not (Test-Path $cssPath) -or (Get-Content -Raw -Path $cssPath) -cne $cssContent) { $mismatches += $cssPath }
    if (-not (Test-Path $dartPath) -or (Get-Content -Raw -Path $dartPath) -cne $dartContent) { $mismatches += $dartPath }
    if ($mismatches.Count -gt 0) {
        Write-Error ("Generated files are stale: " + ($mismatches -join ', '))
    }
    Write-Output 'Generated CSS and Dart token files are current.'
    exit 0
}

New-Item -ItemType Directory -Force -Path (Split-Path -Parent $cssPath) | Out-Null
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dartPath) | Out-Null
$utf8WithoutBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($cssPath, $cssContent, $utf8WithoutBom)
[System.IO.File]::WriteAllText($dartPath, $dartContent, $utf8WithoutBom)
Write-Output "Generated $cssPath"
Write-Output "Generated $dartPath"
