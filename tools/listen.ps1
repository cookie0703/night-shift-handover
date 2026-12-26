# Waits until a letter is in the mailbox, prints its name and ends.
# Run it in the background. If your tool stops long commands, use -Minutes and call it again.
# Exit code 0: a letter is there. Exit code 3: none came in that time.
param(
    [Parameter(Mandatory)][string]$Root,
    [Parameter(Mandatory)][ValidatePattern('^[\w-]+$')][string]$To,
    [double]$Hours = 8,
    [double]$Minutes,
    [int]$Every = 10
)
if (-not $PSBoundParameters.ContainsKey('Minutes')) { $Minutes = $Hours * 60 }
$box = Join-Path $Root $To
$end = (Get-Date).AddMinutes($Minutes)
while ($true) {
    if (Test-Path -LiteralPath $box) {
        $new = @(Get-ChildItem -LiteralPath $box -Filter *.md -File | Sort-Object Name)
        if ($new.Count) { $new | ForEach-Object { "letter: $($_.Name)" }; exit 0 }
    }
    $left = ($end - (Get-Date)).TotalSeconds
    if ($left -le 0) { "no letter in $Minutes minutes"; exit 3 }
    Start-Sleep -Milliseconds ([int](1000 * [math]::Min($Every, $left)) + 1)
}
