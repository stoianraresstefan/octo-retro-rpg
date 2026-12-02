$ErrorActionPreference = 'Stop'

$event = [Console]::In.ReadToEnd() | ConvertFrom-Json

if ($event.toolName -notin @('powershell', 'bash')) {
    exit 0
}

$toolArgs = $event.toolArgs
if ($toolArgs -is [string]) {
    $toolArgs = $toolArgs | ConvertFrom-Json
}

$command = [string]$toolArgs.command

if ($command -match '(?i)\bgit\s+push\b') {
    @{
        # examples and most basic values
        # permissionDecision = 'deny' | 'allow' | 'ask'
        permissionDecision = 'deny'
        permissionDecisionReason = 'Run git push manually for this repository.'
    } | ConvertTo-Json -Compress
    exit 0
}

if ($command.Trim() -in @('git status', 'git diff --stat')) {
    '{"permissionDecision":"allow"}'
    exit 0
}

# Everything else follows the normal permission flow.
exit 0