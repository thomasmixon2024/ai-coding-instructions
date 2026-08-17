# AI CODING INSTRUCTIONS â€” POWERSHELL / PYTHON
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
   - The generator script itself must strictly adhere to rules 1â€“4 above.

---

## EXECUTION PRIORITY ORDER

1. **Setup:** Confirm/switch to the correct directory and establish the dedicated folder structure with a nested `Logs` directory.
2. **Build:** Construct the code using continuous bug/syntax sweeps, integrated logging, and robust error handling.
3. **Deliver:** Deploy via the mandatory generator script (create folder structure â†’ create â†’ populate â†’ move â†’ set permissions).
4. **Execute & Report:** Ensure the runnable script outputs colored Success/Failure statuses, saves telemetry to the `Logs` folder, and displays purple suggestions with brighter purple resolution code.

---

## INJECTION NOTES

This protocol is designed to be permanent context.  
When loaded as a system prompt, every subsequent coding request must obey these rules without exception.
