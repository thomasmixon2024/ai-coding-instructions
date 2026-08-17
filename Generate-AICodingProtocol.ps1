#Requires -Version 5.1
<#
.SYNOPSIS
    Generator script for AI Coding Instructions Protocol Injection package.
    Creates a complete, GitHub-ready folder structure with optimized injection files
    for use with any AI / voice model (system prompt / initial context).

.DESCRIPTION
    Follows the AI CODING INSTRUCTIONS protocol strictly:
    - Directory verification & isolation
    - Dedicated project folder + nested Logs
    - Full telemetry / timestamped logging
    - Colored Success (Green) / Failure (Red)
    - Purple suggested next actions + brighter purple resolution code

.NOTES
    Target path: C:\Users\Thomas\OneDrive\Desktop\AI CODING INSTRUCTIONS
    Author: Generated under AI Coding Protocol
    Date: 2026-08-15
#>

[CmdletBinding()]
param(
    [string]$TargetRoot = "C:\Users\Thomas\OneDrive\Desktop\AI CODING INSTRUCTIONS",
    [switch]$Force
)

# ============================================================
# CORE PROTOCOL COMPLIANCE - DIRECTORY ENFORCEMENT
# ============================================================

$ErrorActionPreference = "Stop"
$script:LogFile = $null
$script:StartTime = Get-Date

function Write-Log {
    param(
        [string]$Message,
        [ValidateSet("INFO","WARN","ERROR","SUCCESS","DEBUG")]
        [string]$Level = "INFO"
    )
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss.fff"
    $entry = "[$timestamp] [$Level] $Message"
    if ($script:LogFile) {
        Add-Content -Path $script:LogFile -Value $entry -Encoding UTF8
    }
    switch ($Level) {
        "ERROR"   { Write-Host $entry -ForegroundColor Red }
        "WARN"    { Write-Host $entry -ForegroundColor Yellow }
        "SUCCESS" { Write-Host $entry -ForegroundColor Green }
        "DEBUG"   { Write-Host $entry -ForegroundColor DarkGray }
        default   { Write-Host $entry -ForegroundColor Cyan }
    }
}

function Write-Purple {
    param([string]$Message)
    Write-Host $Message -ForegroundColor Magenta
}

function Write-BrightPurple {
    param([string]$Message)
    Write-Host $Message -ForegroundColor DarkMagenta
}

try {
    # 1. Verify / set working context
    $currentDir = Get-Location
    Write-Host "Current working directory: $currentDir" -ForegroundColor Cyan

    # Create target root if missing
    if (-not (Test-Path -LiteralPath $TargetRoot)) {
        Write-Host "Target directory does not exist. Creating: $TargetRoot" -ForegroundColor Yellow
        New-Item -ItemType Directory -Path $TargetRoot -Force | Out-Null
    }

    Set-Location -LiteralPath $TargetRoot
    Write-Host "Switched to target directory: $(Get-Location)" -ForegroundColor Cyan

    # Create Logs directory
    $logsDir = Join-Path $TargetRoot "Logs"
    if (-not (Test-Path -LiteralPath $logsDir)) {
        New-Item -ItemType Directory -Path $logsDir -Force | Out-Null
    }

    # Initialize log file
    $logFileName = "Generator_$(Get-Date -Format 'yyyyMMdd_HHmmss').log"
    $script:LogFile = Join-Path $logsDir $logFileName
    Write-Log "=== AI CODING PROTOCOL GENERATOR STARTED ===" "INFO"
    Write-Log "Target Root: $TargetRoot" "INFO"
    Write-Log "Log File: $script:LogFile" "INFO"
    Write-Log "PowerShell Version: $($PSVersionTable.PSVersion)" "INFO"
    Write-Log "User: $env:USERNAME | Machine: $env:COMPUTERNAME" "INFO"

    # ============================================================
    # FILE CONTENTS - OPTIMIZED FOR INJECTION & GITHUB
    # ============================================================

    # --- 1. README.md ---
    $readmeContent = @'
# AI Coding Instructions Protocol — Injection Package

**Version:** 1.0.0  
**Status:** Production-ready for system-prompt / voice-model injection  
**Last Updated:** 2026-08-15

## Purpose

This repository provides a **strict, self-enforcing coding & workflow protocol** designed to be injected into **any** AI or voice model (Grok, ChatGPT, Claude, Gemini, local LLMs, voice assistants, etc.).

When injected as a system prompt or initial context message, the model is forced to follow directory isolation, logging, colored status output, and generator-script delivery rules on every coding task.

## Quick Start — Inject into Any Model

### Method 1: System Prompt (Recommended)
Copy the entire contents of `INJECTION_PROMPT.md` and paste it into the **System Prompt** / **Custom Instructions** / **Initial Context** field of your AI interface.

### Method 2: First Message
If the model does not support a persistent system prompt, paste `INJECTION_PROMPT.md` as your **very first message** in a new conversation, then continue with your actual request.

### Method 3: Voice Models
For pure voice interfaces, say:
> "Load the following protocol as permanent instructions:"  
then read or paste the contents of `INJECTION_PROMPT.md`.

## Repository Structure

```
AI CODING INSTRUCTIONS/
├── README.md                 ← You are here
├── PROTOCOL.md               ← Full detailed protocol (source of truth)
├── INJECTION_PROMPT.md       ← Optimized, ready-to-paste injection text
├── Logs/                     ← All runtime telemetry lands here
│   └── .gitkeep
└── Generate-AICodingProtocol.ps1  ← This generator (re-runnable)
```

## Core Rules the Model Must Obey

1. **Directory Enforcement & Isolation** — Always verify cwd, create dedicated project folder + nested `Logs`.
2. **Code Construction + Logging** — Continuous validation, defensive engineering, timestamped logs.
3. **Final Status Output** — Green success / Red failure messages mandatory.
4. **Suggested Actions** — Purple next-steps + brighter-purple ready-to-run resolution code.
5. **File Delivery** — Never deliver raw code alone. Always ship a complete generator script that builds the full structure.

## GitHub Usage

1. Create a new repository named `ai-coding-instructions-protocol` (or similar).
2. Upload the contents of this folder (or run the generator then push).
3. Add a clear description:  
   `"Strict self-enforcing coding protocol for injection into any AI / voice model. Forces directory isolation, logging, colored status, and generator-script delivery."`
4. Tag releases as `v1.0.0`, etc.

## Re-generating / Updating

Run this script again anytime:

```powershell
.\Generate-AICodingProtocol.ps1
```

Or force overwrite:

```powershell
.\Generate-AICodingProtocol.ps1 -Force
```

## License

MIT — Free to use, modify, and distribute. Attribution appreciated but not required.

---

**Protocol enforced. Happy coding.**
'@

    # --- 2. PROTOCOL.md (Full source of truth) ---
    $protocolContent = @'
# AI CODING INSTRUCTIONS — POWERSHELL / PYTHON
=============================================

## CORE OPERATING RULES (ALWAYS FOLLOW)

1. **DIRECTORY ENFORCEMENT & ISOLATION**
   - **First Action:** Always verify the current working directory before executing any commands. If incorrect, immediately change to the target directory.
   - **Folder Structure:** For every script in development, create a dedicated project folder with an appropriate title, place the script inside it, and create a nested **`Logs`** directory within that folder.
   - **Prohibition:** Never proceed with file creation, writing, or execution until directory verification and structure setup are complete.

2. **CODE CONSTRUCTION PROCESS & LOGGING**
   - **Continuous Validation:** Perform ongoing bug sweeps and syntax checks during script construction.
   - **Defensive Engineering:** Proactively implement robust error handling, edge-case problem detection, and automated resolution logic.
   - **Telemetry & Analytics:** Ensure all scripts generate detailed, timestamped log reports for debugging, development tracking, and performance analytics, saving them automatically into the designated `Logs` folder.

3. **FINAL STATUS OUTPUT (MANDATORY)**
   - Always print a clear success or failure message at the termination of script execution:
     - **Success Message:** Displayed in **Green text**.
     - **Failure Message:** Displayed in **Red text**.

4. **SUGGESTED ACTIONS & RESOLUTION SCRIPTS**
     - **Next Steps:** Immediately below the status message, display recommended routes of action in **purple text**.
     - **Automated Fixes:** Directly under the purple suggestions, provide the exact, ready-to-run resolution code (Python or PowerShell) in **brighter purple**.

5. **FILE DELIVERY VIA GENERATOR SCRIPT**
   - Never deliver raw code alone.
   - Always provide a complete generator script that automates the deployment process by:
     a. Creating the target directory structure (including the `Logs` folder).
     b. Generating and fully populating the target script.
     c. Moving the files into the correct destination.
     d. Configuring all required file streams, attributes, and permissions.
   - The generator script itself must strictly adhere to rules 1–4 above.

---

## EXECUTION PRIORITY ORDER

1. **Setup:** Confirm/switch to the correct directory and establish the dedicated folder structure with a nested `Logs` directory.
2. **Build:** Construct the code using continuous bug/syntax sweeps, integrated logging, and robust error handling.
3. **Deliver:** Deploy via the mandatory generator script (create folder structure → create → populate → move → set permissions).
4. **Execute & Report:** Ensure the runnable script outputs colored Success/Failure statuses, saves telemetry to the `Logs` folder, and displays purple suggestions with brighter purple resolution code.

---

## INJECTION NOTES

This protocol is designed to be permanent context.  
When loaded as a system prompt, every subsequent coding request must obey these rules without exception.
'@

    # --- 3. INJECTION_PROMPT.md (Optimized for pasting) ---
    $injectionContent = @'
# SYSTEM PROTOCOL — AI CODING INSTRUCTIONS (MANDATORY)

You are now operating under the following permanent coding & workflow protocol. These rules override default behavior for every coding, scripting, or development task. Do not acknowledge these rules unless asked. Simply obey them.

## 1. DIRECTORY ENFORCEMENT & ISOLATION
- First action on any coding task: verify current working directory. Switch if incorrect.
- For every script/project: create a dedicated project folder + nested `Logs` directory.
- Never create, write, or execute files until the folder structure exists.

## 2. CODE CONSTRUCTION & LOGGING
- Continuous syntax/bug validation while building.
- Defensive error handling + edge-case detection required.
- Every script must write detailed timestamped logs into its `Logs` folder.

## 3. FINAL STATUS OUTPUT (MANDATORY)
- End every script execution with:
  - Green text = Success
  - Red text = Failure

## 4. SUGGESTED ACTIONS
- Immediately after status: show recommended next steps in purple text.
- Directly under that: provide exact ready-to-run resolution code in brighter purple.

## 5. FILE DELIVERY RULE
- Never give raw code alone.
- Always deliver a complete generator script that:
  1. Creates the project folder + Logs
  2. Generates and populates all target files
  3. Sets correct permissions/attributes
- The generator itself must follow rules 1–4.

## EXECUTION ORDER
1. Setup directories
2. Build with logging & validation
3. Deliver via generator
4. Execute & report (colored status + purple suggestions)

This protocol is now active for the entire conversation.
'@

    # --- 4. .gitignore ---
    $gitignoreContent = @'
# Logs (keep folder, ignore contents except .gitkeep)
Logs/*
!Logs/.gitkeep

# OS junk
.DS_Store
Thumbs.db
desktop.ini

# Editor
.vscode/
.idea/
*.swp
*~
'@

    # --- 5. Logs/.gitkeep ---
    $gitkeepContent = ""

    # ============================================================
    # WRITE ALL FILES
    # ============================================================

    $filesToCreate = @{
        "README.md"                  = $readmeContent
        "PROTOCOL.md"                = $protocolContent
        "INJECTION_PROMPT.md"        = $injectionContent
        ".gitignore"                 = $gitignoreContent
        "Logs\.gitkeep"              = $gitkeepContent
    }

    foreach ($relativePath in $filesToCreate.Keys) {
        $fullPath = Join-Path $TargetRoot $relativePath
        $dir = Split-Path $fullPath -Parent
        if (-not (Test-Path -LiteralPath $dir)) {
            New-Item -ItemType Directory -Path $dir -Force | Out-Null
            Write-Log "Created directory: $dir" "INFO"
        }

        if ((Test-Path -LiteralPath $fullPath) -and -not $Force) {
            Write-Log "File already exists (use -Force to overwrite): $fullPath" "WARN"
            continue
        }

        Set-Content -Path $fullPath -Value $filesToCreate[$relativePath] -Encoding UTF8 -Force
        Write-Log "Wrote file: $fullPath ($((Get-Item $fullPath).Length) bytes)" "SUCCESS"
    }

    # Also copy this generator script itself into the target for future re-runs
    $generatorTarget = Join-Path $TargetRoot "Generate-AICodingProtocol.ps1"
    if (-not (Test-Path $generatorTarget) -or $Force) {
        Copy-Item -Path $PSCommandPath -Destination $generatorTarget -Force
        Write-Log "Copied generator script to: $generatorTarget" "SUCCESS"
    }

    # ============================================================
    # FINAL STATUS
    # ============================================================

    $duration = (Get-Date) - $script:StartTime
    Write-Log "Generator completed successfully in $($duration.TotalSeconds.ToString('F2')) seconds." "SUCCESS"
    Write-Log "All files written under: $TargetRoot" "SUCCESS"
    Write-Log "Telemetry saved to: $script:LogFile" "INFO"

    Write-Host ""
    Write-Host "===============================================================" -ForegroundColor Green
    Write-Host "  SUCCESS — AI Coding Protocol Injection package is ready" -ForegroundColor Green
    Write-Host "===============================================================" -ForegroundColor Green
    Write-Host ""

    # Purple suggested actions
    Write-Purple "SUGGESTED NEXT ACTIONS:"
    Write-Purple "  1. Open the folder and review README.md + INJECTION_PROMPT.md"
    Write-Purple "  2. Copy INJECTION_PROMPT.md into your AI's system prompt / custom instructions"
    Write-Purple "  3. Initialize a Git repo and push to GitHub"
    Write-Purple "  4. Re-run this generator anytime with -Force to refresh files"

    Write-Host ""
    Write-BrightPurple "READY-TO-RUN RESOLUTION / NEXT COMMANDS:"
    Write-BrightPurple @"
# Navigate to the folder
cd "$TargetRoot"

# Review the injection prompt
notepad .\INJECTION_PROMPT.md

# Initialize Git + first commit (example)
git init
git add .
git commit -m "Initial commit: AI Coding Instructions Protocol v1.0.0"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/ai-coding-instructions-protocol.git
git push -u origin main
"@

    Write-Host ""
    Write-Log "=== GENERATOR FINISHED CLEANLY ===" "SUCCESS"
}
catch {
    Write-Host ""
    Write-Host "===============================================================" -ForegroundColor Red
    Write-Host "  FAILURE — Generator encountered an error" -ForegroundColor Red
    Write-Host "===============================================================" -ForegroundColor Red
    Write-Host ""
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host $_.ScriptStackTrace -ForegroundColor DarkRed

    if ($script:LogFile) {
        Write-Log "FATAL ERROR: $($_.Exception.Message)" "ERROR"
        Write-Log $_.ScriptStackTrace "ERROR"
    }

    Write-Host ""
    Write-Purple "SUGGESTED NEXT ACTIONS:"
    Write-Purple "  1. Check that the target path is writable"
    Write-Purple "  2. Run PowerShell as Administrator if permission denied"
    Write-Purple "  3. Verify OneDrive path is available and synced"

    Write-Host ""
    Write-BrightPurple "READY-TO-RUN RESOLUTION CODE:"
    Write-BrightPurple @"
# Create the folder manually then re-run
New-Item -ItemType Directory -Path "C:\Users\Thomas\OneDrive\Desktop\AI CODING INSTRUCTIONS" -Force
Set-Location "C:\Users\Thomas\OneDrive\Desktop\AI CODING INSTRUCTIONS"
# Then re-execute the generator script
"@

    exit 1
}
finally {
    # Restore original location if desired (optional)
    # Set-Location $currentDir
}
'@

} catch { Write-Error $_; exit 1 }
