
Edition GCP VM using VS Code

Install Remote SSH extension
```
SSH Config File
notepad $HOME\.ssh\config


Host gcp-tick-data
    HostName 34.56.117.16
    User infinix
    IdentityFile C:\Users\infinix\.ssh\google_compute_engine

```

private SSH key permissions are too open

```
<!-- Remove inherited permissions -->
ica1cls $HOME\.ssh\google_compute_engine /inheritance:r

Grant permission only to your user
icacls $HOME\.ssh\google_compute_engine /grant:r "$($env:USERNAME):(R)"

Remove other users
icacls $HOME\.ssh\google_compute_engine /remove "Authenticated Users"
icacls $HOME\.ssh\google_compute_engine /remove "Users"
icacls $HOME\.ssh\google_compute_engine /remove "CodexSandboxUsers"

icacls $HOME\.ssh\google_compute_engine

4️⃣ Verify permissions
icacls $HOME\.ssh\google_compute_engine

Try SSH
gcp-tick-data
```