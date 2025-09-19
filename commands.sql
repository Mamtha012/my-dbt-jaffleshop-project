-- windows

virutualenv venv
venv\Scripts\activatecd 

ou can change the execution policy just for your user, without affecting the system.

🛠 Step-by-step fix:

Open PowerShell as Administrator:

Press Start

Search for PowerShell

Right-click → Run as administrator

Run this command:

Set-ExecutionPolicy RemoteSigned -Scope CurrentUser


Press Y when prompted to confirm.

This will allow you to run locally created scripts (like activate.ps1) but still block unknown scripts from the internet.

🔁 Now try again:

Once you've set the policy, return to your VS Code terminal, and run:

.\venv\Scripts\Activate.ps1

{{ source('jaffle_shop', 'customers') }}
{{source('jaffle_shop', 'orders')}}
{{ source('stripe', 'payment') }}