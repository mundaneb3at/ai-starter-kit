# hooks.tests.ps1 - offline tests for the two optional Claude Code hooks in tools\claude-code\hooks\.
# Each hook runs as Claude Code runs it: a child powershell.exe with the event JSON on stdin.
# The rules-reshow counter goes to a throwaway TEMP folder, never your real one. ASCII only.
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\hooks.tests.ps1
# Exit 0 = all passed, 1 = a failure (each check prints PASS or FAIL).
$ErrorActionPreference = 'Stop'
$Repo = Split-Path $PSScriptRoot -Parent
$Gate = Join-Path $Repo 'tools\claude-code\hooks\ps51-command-gate.ps1'
$Reshow = Join-Path $Repo 'tools\claude-code\hooks\rules-reshow.ps1'
$Fence = '```'

$script:pass = 0; $script:fail = 0
function Check([bool]$Cond, [string]$Name) {
    if ($Cond) { $script:pass++; Write-Output "PASS  $Name" } else { $script:fail++; Write-Output "FAIL  $Name" }
}
function Invoke-Hook([string]$Script, [string]$StdIn) {
    # A plain pipe (ASCII, no byte-order mark), like Claude Code's own stdin. A .NET Process stdin
    # writer can prepend a UTF-8 BOM on some machines, which no real hook call ever sends.
    $out = $StdIn | powershell.exe -NoProfile -ExecutionPolicy Bypass -File $Script
    [pscustomobject]@{ Exit = $LASTEXITCODE; Out = (@($out) -join "`n").Trim() }
}
function Get-StopJson([string]$Reply, [bool]$Active = $false) {
    @{ stop_hook_active = $Active; last_assistant_message = $Reply; transcript_path = '' } | ConvertTo-Json -Compress
}
function Test-Blocks($r) { $r.Exit -eq 0 -and $r.Out -and (($r.Out | ConvertFrom-Json).decision -eq 'block') }

# ---- ps51-command-gate.ps1 (Stop hook)
$ok = Invoke-Hook $Gate (Get-StopJson "Run this:`n${Fence}powershell`nGet-ChildItem; if (`$?) { Write-Output done }`n${Fence}")
Check ($ok.Exit -eq 0 -and -not $ok.Out) 'gate: valid PS 5.1 block -> allowed (no output, exit 0)'
$r = Invoke-Hook $Gate (Get-StopJson "${Fence}powershell`nnpm install && npm test`n${Fence}")
Check (Test-Blocks $r) 'gate: && -> blocked'
Check ($r.Out -match 'Windows PowerShell 5\.1') 'gate: block reason names Windows PowerShell 5.1'
Check (Test-Blocks (Invoke-Hook $Gate (Get-StopJson "${Fence}ps1`n`$x = `$a ? 1 : 2`n${Fence}"))) 'gate: ternary in a ps1 fence -> blocked'
Check (Test-Blocks (Invoke-Hook $Gate (Get-StopJson "${Fence}powershell`nGet-Content <your-file>`n${Fence}"))) 'gate: <placeholder> -> blocked'
$r = Invoke-Hook $Gate (Get-StopJson "${Fence}powershell`nnpm install && npm test`n${Fence}" $true)
Check ($r.Exit -eq 0 -and -not $r.Out) 'gate: stop_hook_active -> one retry only, allowed'
$r = Invoke-Hook $Gate (Get-StopJson "${Fence}powershell`nPS C:\work> npm install && npm test`n${Fence}")
Check ($r.Exit -eq 0 -and -not $r.Out) 'gate: console transcript (PS C:\> prompt) is not judged'
$r = Invoke-Hook $Gate (Get-StopJson "${Fence}bash`nnpm install && npm test`n${Fence}")
Check ($r.Exit -eq 0 -and -not $r.Out) 'gate: bash fence is ignored'
$r = Invoke-Hook $Gate 'this is not json'
Check ($r.Exit -eq 0 -and -not $r.Out) 'gate: malformed input fails open'

$Tmp = Join-Path ([IO.Path]::GetTempPath()) ('kit-hooks-test-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $Tmp | Out-Null
$oldTemp = $env:TEMP
try {
    $tr = Join-Path $Tmp 'transcript.jsonl'
    $line = @{ type = 'assistant'; message = @{ content = @(@{ type = 'text'; text = "${Fence}powershell`na && b`n${Fence}" }) } } | ConvertTo-Json -Compress -Depth 6
    [IO.File]::WriteAllText($tr, (@{ type = 'user' } | ConvertTo-Json -Compress) + "`n" + $line + "`n")
    $in = @{ stop_hook_active = $false; last_assistant_message = ''; transcript_path = $tr } | ConvertTo-Json -Compress
    Check (Test-Blocks (Invoke-Hook $Gate $in)) 'gate: falls back to the transcript when the reply field is empty'

    # ---- rules-reshow.ps1 (UserPromptSubmit hook): every 5th prompt re-shows the rules from AGENTS.md
    $env:TEMP = $Tmp
    $proj = Join-Path $Tmp 'work\projects\demo'; New-Item -ItemType Directory -Path $proj -Force | Out-Null
    $agents = "# AGENTS`n`n## Right-now rules`n`n- Rule one, see " + [char]0xA7 + "2.`n- Rule two " + [char]0x2014 + " short.`n`n## Other`n- not a rule`n"
    [IO.File]::WriteAllText((Join-Path $Tmp 'work\AGENTS.md'), $agents, (New-Object System.Text.UTF8Encoding($false)))
    $in = @{ session_id = 'sess-1'; cwd = $proj; prompt = 'hi' } | ConvertTo-Json -Compress
    $outs = @(1..5 | ForEach-Object { (Invoke-Hook $Reshow $in).Out })
    Check (@($outs[0..3] | Where-Object { $_ }).Count -eq 0) 'reshow: prompts 1-4 print nothing'
    Check ($outs[4] -match 'Right-now rules' -and $outs[4] -match '- Rule one' -and $outs[4] -match '- Rule two') 'reshow: prompt 5 re-shows the rules found in a parent folder'
    Check ($outs[4] -notmatch 'not a rule') 'reshow: stops at the next heading'
    Check ($outs[4] -match 'see section 2' -and $outs[4] -match 'Rule two \? short' -and $outs[4] -notmatch '[^\x09\x0A\x0D\x20-\x7E]') 'reshow: output is ASCII (section sign spelled out, other non-ASCII -> ?)'
    $evil = @{ session_id = '..\..\escape'; cwd = $proj; prompt = 'hi' } | ConvertTo-Json -Compress
    [void](Invoke-Hook $Reshow $evil)
    Check ((Test-Path (Join-Path $Tmp 'rules-reshow-escape.count')) -and -not (Test-Path (Join-Path (Split-Path $Tmp) 'escape.count'))) 'reshow: session id is sanitised (counter stays in TEMP)'
    $none = Join-Path $Tmp 'elsewhere'; New-Item -ItemType Directory -Path $none | Out-Null
    $in2 = @{ session_id = 'sess-2'; cwd = $none; prompt = 'hi' } | ConvertTo-Json -Compress
    $env:CLAUDE_PROJECT_DIR = $none
    $o2 = @(1..5 | ForEach-Object { (Invoke-Hook $Reshow $in2).Out })
    Check (@($o2 | Where-Object { $_ }).Count -eq 0) 'reshow: no AGENTS.md above the folder -> silent'
} finally {
    $env:TEMP = $oldTemp
    Remove-Item Env:\CLAUDE_PROJECT_DIR -ErrorAction SilentlyContinue
    Remove-Item -LiteralPath $Tmp -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Output "TESTS: $script:pass passed, $script:fail failed"
if ($script:fail -gt 0) { exit 1 }
exit 0
