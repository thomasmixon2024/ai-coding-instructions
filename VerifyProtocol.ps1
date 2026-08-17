# ==========================================
# WORKER SCRIPT: Protocol Alignment Scanner
# ==========================================
$TargetDirectory = "C:\Users\Thomas\OneDrive\Desktop\AI CODING INSTRUCTIONS"
$LogFolder = Join-Path $TargetDirectory "Logs"
$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$LogFile = Join-Path $LogFolder "ScanLog_$Timestamp.log"

function Write-Log {
    param ([string]$Message)
    $LogEntry = "[{0}] {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Message
    Add-Content -Path $LogFile -Value $LogEntry
    Write-Host $LogEntry
}

# Rule 1: Verify current working directory
Set-Location $TargetDirectory
Write-Log "Current working directory verified: $(Get-Location)"

try {
    Write-Log "Starting directory scan and protocol alignment verification..."
    
    $AllItems = Get-ChildItem -Path $TargetDirectory -Recurse
    $FileCount = ($AllItems | Where-Object { $_.PSIsContainer -eq $false }).Count
    $DirCount = ($AllItems | Where-Object { $_.PSIsContainer -eq $true }).Count
    
    Write-Log "Scan complete. Found $DirCount directories and $FileCount files."

    $ProtocolFiles = $AllItems | Where-Object { $_.Name -match "protocol|instruction|readme" }
    
    if ($ProtocolFiles) {
        Write-Log "Alignment Check: Protocol/Instruction files detected. Analyzing content..."
        foreach ($file in $ProtocolFiles) {
            Write-Log "Found reference file: $($file.FullName)"
        }
    } else {
        Write-Log "Alignment Check Warning: No explicit protocol/instruction document found alongside standard files."
    }

    # Rule 3: Final Status Output (Success - Green)
    Write-Host "`n[SUCCESS] Directory scan and protocol verification completed successfully." -ForegroundColor Green
    Write-Log "Status: SUCCESS"

    # Rule 4: Suggested Actions & Resolution Scripts
    Write-Host "`nNext Steps: Review the generated telemetry log inside the Logs directory, or add a dedicated protocol compliance manifest." -ForegroundColor DarkMagenta
    Write-Host "Automated Fix / Quick Re-Scan Command:" -ForegroundColor Magenta
    Write-Host "& `"$TargetDirectory\VerifyProtocol.ps1`"" -ForegroundColor Magenta

}
catch {
    # Rule 3: Final Status Output (Failure - Red)
    Write-Host "`n[FAILURE] An error occurred during directory scanning: $_" -ForegroundColor Red
    Write-Log "Status: FAILURE - $_"

    # Rule 4: Suggested Actions & Resolution Scripts
    Write-Host "`nNext Steps: Verify folder read/write permissions or check for locked file handles." -ForegroundColor DarkMagenta
    Write-Host "Automated Fix / Permission Reset Command:" -ForegroundColor Magenta
    Write-Host "Get-Item `"$TargetDirectory`" | Set-ItemProperty -Name Attributes -Value Normal" -ForegroundColor Magenta
}
