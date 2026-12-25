# Letters between assistants as plain files: <Root>\<To>\<time>_<From>_<Subject>.md
param(
    [Parameter(Mandatory)][ValidateSet('send','list','read','done')][string]$Do,
    [Parameter(Mandatory)][string]$Root,
    [Parameter(Mandatory)][ValidatePattern('^[\w-]+$')][string]$To,
    [ValidatePattern('^[\w-]+$')][string]$From,
    [string]$Subject,
    [string]$Body,
    [string]$Name
)
$ErrorActionPreference = 'Stop'
$box = Join-Path $Root $To
New-Item -ItemType Directory -Force (Join-Path $box 'done') | Out-Null
$box = (Resolve-Path -LiteralPath $box).ProviderPath
if ($Do -in 'read','done') {
    if (-not $Name -or $Name -ne [IO.Path]::GetFileName($Name)) { throw 'Give -Name, a file name from list.' }
    $file = Join-Path $box $Name
}
switch ($Do) {
    'send' {
        if (-not $From -or -not $Subject) { throw 'Give -From and -Subject.' }
        $short = ($Subject -replace '[^\w-]+','_').Trim('_')
        if ($short.Length -gt 60) { $short = $short.Substring(0,60) }
        $file = '{0}_{1}_{2}.md' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'), $From, $short
        # Written under another name first, so that a listener never sees half a letter.
        $part = Join-Path $box "$file.part"
        [IO.File]::WriteAllText($part, "From: $From`nSubject: $Subject`n`n$Body`n", (New-Object Text.UTF8Encoding $false))
        Move-Item -LiteralPath $part -Destination (Join-Path $box $file)
        $file
    }
    'list' { Get-ChildItem -LiteralPath $box -Filter *.md -File | Sort-Object Name | ForEach-Object Name }
    'read' { Get-Content -LiteralPath $file -Raw -Encoding UTF8 }
    'done' { Move-Item -LiteralPath $file -Destination (Join-Path $box 'done') }
}