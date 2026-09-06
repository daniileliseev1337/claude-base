# prompt-detector.ps1 - UserPromptSubmit hook for Codex (port of the Claude hooks
# grilling-detector / routing-detector / understanding-map-detector).
# Reads the hook JSON from stdin, matches the user prompt against trigger phrases
# and, on a hit, prints the reminder text to stdout: Codex adds plain stdout of a
# UserPromptSubmit hook as developer context (limit additionalContextLimit, 2500).
#
# -Kind grilling      triggers/reminder: <skills>\domain-grilling\{triggers,reminder}.txt
# -Kind routing       triggers: <skills>\domain-grilling\triggers.txt,
#                     reminder: <this dir>\routing-reminder.txt (Codex wording)
# -Kind understanding triggers/reminder: <skills>\understanding-map\{triggers,reminder}.txt
# <skills> = %USERPROFILE%\.agents\skills (Codex copies, already adapted for Codex),
# fallback %USERPROFILE%\.claude\skills.
#
# ASCII-only source on purpose (PowerShell 5.1 / no-BOM robustness); Cyrillic lives
# in the UTF-8 sidecar files. Fail-open: any error => exit 0 with no output.
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('grilling', 'routing', 'understanding')]
    [string]$Kind
)
$ErrorActionPreference = 'SilentlyContinue'
try {
    [Console]::InputEncoding  = [System.Text.Encoding]::UTF8
    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
} catch { }
try {
    $raw = [Console]::In.ReadToEnd()
    if ([string]::IsNullOrWhiteSpace($raw)) { exit 0 }
    $data = $raw | ConvertFrom-Json
    $prompt = [string]$data.prompt
    if ([string]::IsNullOrWhiteSpace($prompt)) { exit 0 }
    $lc = $prompt.ToLowerInvariant()

    $skillsRoots = @(
        (Join-Path $env:USERPROFILE '.agents\skills'),
        (Join-Path $env:USERPROFILE '.claude\skills')
    )
    $skill = if ($Kind -eq 'understanding') { 'understanding-map' } else { 'domain-grilling' }
    $trigFile = $null
    $remFile = $null
    foreach ($root in $skillsRoots) {
        $candidate = Join-Path (Join-Path $root $skill) 'triggers.txt'
        if (-not $trigFile -and (Test-Path -LiteralPath $candidate)) { $trigFile = $candidate }
        $candidate = Join-Path (Join-Path $root $skill) 'reminder.txt'
        if (-not $remFile -and (Test-Path -LiteralPath $candidate)) { $remFile = $candidate }
    }
    if ($Kind -eq 'routing') { $remFile = Join-Path $PSScriptRoot 'routing-reminder.txt' }
    if (-not $trigFile -or -not $remFile) { exit 0 }
    if (-not (Test-Path -LiteralPath $remFile)) { exit 0 }

    $hit = $false
    foreach ($line in (Get-Content -LiteralPath $trigFile -Encoding UTF8)) {
        $t = $line.Trim()
        if (-not $t -or $t.StartsWith('#')) { continue }
        if ($lc.Contains($t.ToLowerInvariant())) { $hit = $true; break }
    }
    if (-not $hit) { exit 0 }

    $text = Get-Content -LiteralPath $remFile -Encoding UTF8 -Raw
    if ([string]::IsNullOrWhiteSpace($text)) { exit 0 }
    $text = $text.TrimEnd()
    if ($text.Length -gt 2400) { $text = $text.Substring(0, 2400) }
    Write-Output $text
    exit 0
} catch {
    exit 0
}
