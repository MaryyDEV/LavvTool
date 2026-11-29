# Создаем текстовый файл на рабочем столе
$desktop = [Environment]::GetFolderPath("Desktop")
$filePath = Join-Path $desktop "pwned_by_clickfix.txt"

# Текст, который запишем в файл
$content = "Успех! PowerShell отработал из памяти. Время: $(Get-Date)"

# Записываем файл
Set-Content -Path $filePath -Value $content

