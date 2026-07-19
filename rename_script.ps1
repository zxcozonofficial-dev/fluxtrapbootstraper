$baseDir = "c:\Users\justzipka\Desktop\MyCustomClient"

# 1. Replace text in files
Write-Host "Replacing text in files..."
$filesToModify = Get-ChildItem -Path $baseDir -Recurse -Include *.cs, *.xaml, *.json, *.csproj, *.sln, *.md, *.resx -File

foreach ($file in $filesToModify) {
    $content = Get-Content -Path $file.FullName -Raw
    if ($content -match "(?i)bloxstrap") {
        # Using .NET Replace for exact case matching
        $content = $content.Replace("Bloxstrap", "Fluxtrap")
        $content = $content.Replace("bloxstrap", "fluxtrap")
        $content = $content.Replace("BLOXSTRAP", "FLUXTRAP")
        
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
        Write-Host "Updated $($file.Name)"
    }
}

# 2. Rename files
Write-Host "Renaming files..."
$filesToRename = Get-ChildItem -Path $baseDir -Recurse -File | Where-Object { $_.Name -match "(?i)bloxstrap" }
foreach ($file in $filesToRename) {
    $newName = $file.Name -ireplace "Bloxstrap", "Fluxtrap"
    Rename-Item -Path $file.FullName -NewName $newName
    Write-Host "Renamed file to $newName"
}

# 3. Rename directories (bottom-up to avoid path invalidation)
Write-Host "Renaming directories..."
$dirsToRename = Get-ChildItem -Path $baseDir -Recurse -Directory | Where-Object { $_.Name -match "(?i)bloxstrap" } | Sort-Object -Property @{Expression={$_.FullName.Length}; Descending=$true}
foreach ($dir in $dirsToRename) {
    $newName = $dir.Name -ireplace "Bloxstrap", "Fluxtrap"
    Rename-Item -Path $dir.FullName -NewName $newName
    Write-Host "Renamed dir to $newName"
}

Write-Host "Renaming complete!"
