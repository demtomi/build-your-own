# Saves one API key into your key file without showing it on screen.
# Windows: right-click this file and choose "Run with PowerShell".
# Your AI never runs this file and never sees the key. You paste the key here.
$dir = if ($env:BUSINESS_DIR) { $env:BUSINESS_DIR } else { Join-Path $HOME 'business' }
$keyfile = Join-Path $dir '.env'

Write-Host ''
Write-Host 'Save an API key'
$name = (Read-Host 'Key name your AI gave you (for example XERO_API_KEY)').Trim().ToUpper()
if ($name -notmatch '^[A-Z][A-Z0-9_]*$') { Write-Host 'Use only letters, numbers and _ . Nothing saved.'; Read-Host 'Press Enter to close'; exit 1 }

$secure = Read-Host 'Paste the key and press Enter (nothing will show)' -AsSecureString
$value = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)).Trim()
if (-not $value) { Write-Host 'Nothing was pasted. Nothing saved.'; Read-Host 'Press Enter to close'; exit 1 }
if ($value.Contains("'")) { Write-Host "The key contains a ' character. Ask your AI. Nothing saved."; Read-Host 'Press Enter to close'; exit 1 }

New-Item -ItemType Directory -Force -Path $dir | Out-Null
$lines = @()
if (Test-Path $keyfile) { $lines = @(Get-Content $keyfile | Where-Object { $_ -notmatch "^$name=" }) }
$lines += "$name='$value'"
Set-Content -Path $keyfile -Value $lines -Encoding UTF8

# Only your Windows user can read the key file.
icacls $keyfile /inheritance:r /grant:r "$($env:USERNAME):(R,W)" | Out-Null

$gi = Join-Path $dir '.gitignore'
if (-not ((Test-Path $gi) -and (Get-Content $gi | Where-Object { $_ -eq '.env' }))) {
  Add-Content -Path $gi -Value '.env'
  Write-Host 'Added .env to .gitignore so the key never goes to GitHub.'
}

Write-Host "Saved $name ($($value.Length) characters)."
Write-Host 'Go back to your AI and type: key saved'
Read-Host 'Press Enter to close'
