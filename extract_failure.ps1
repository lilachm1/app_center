param(
    [string]$LogFile,
    [string]$YamlFile,
    [string]$ReportFile
)

$log  = Get-Content $LogFile  -ErrorAction SilentlyContinue
$yaml = Get-Content $YamlFile -ErrorAction SilentlyContinue

if (-not $log) { return }

# Find the first line in the log that indicates a failure
$failedLine = $log | Where-Object {
    $_ -match '(\[ERROR\]|CommandFailed|Assertion is false|timed out waiting|Unable to find element|No view found)'
} | Select-Object -First 1

if ($failedLine) {
    Add-Content $ReportFile "    Failed step : $($failedLine.Trim())"
}

# Try to find the matching line number in the source YAML
if ($failedLine -and $yaml) {
    # Extract any quoted value from the failure line (e.g. "Login" from Tap on "Login")
    $quoted = [regex]::Match($failedLine, '"([^"]+)"')
    if (-not $quoted.Success) {
        $quoted = [regex]::Match($failedLine, "'([^']+)'")
    }

    if ($quoted.Success) {
        $searchText = $quoted.Groups[1].Value
        for ($i = 0; $i -lt $yaml.Count; $i++) {
            if ($yaml[$i] -match [regex]::Escape($searchText)) {
                Add-Content $ReportFile "    YAML line $($i + 1)  : $($yaml[$i].Trim())"
                break
            }
        }
    }
}
