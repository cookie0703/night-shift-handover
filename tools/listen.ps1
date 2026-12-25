# Waits until a letter is in the mailbox, prints its name and ends. Run it in the background.
param(
    [Parameter(Mandatory)][string]$Root,
    [Parameter(Mandatory)][ValidatePattern('^[\w-]+$')][string]$To,
    [double]$Hours = 8,
    [int]$Every = 10
)
$box = Join-Path $Root $To
$end = (Get-Date).AddHours($Hours)
do {
    if (Test-Path -LiteralPath $box) {
        $new = @(Get-ChildItem -LiteralPath $box -Filter *.md -File | Sort-Object Name)
        if ($new.Count) { $new | ForEach-Object { "letter: $($_.Name)" }; exit 0 }
    }
    Start-Sleep -Seconds $Every
} while ((Get-Date) -lt $end)
"no letter in $Hours hours"
exit 0