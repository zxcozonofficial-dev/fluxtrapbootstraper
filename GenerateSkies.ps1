Add-Type -AssemblyName System.Drawing

$tempDir = "c:\Users\justzipka\Desktop\fluxtrapbootstraper\library\skies\temp"
if (!(Test-Path $tempDir)) { New-Item -ItemType Directory -Path $tempDir | Out-Null }

function Create-SolidColor($path, $color) {
    $bmp = New-Object System.Drawing.Bitmap(512, 512)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $brush = New-Object System.Drawing.SolidBrush($color)
    $g.FillRectangle($brush, 0, 0, 512, 512)
    $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $bmp.Dispose()
}

# --- STARRY NIGHT ---
Write-Host "Generating Starry Night..."
$starryDir = Join-Path $tempDir "starry"
New-Item -ItemType Directory -Path $starryDir -Force | Out-Null
$rand = New-Object System.Random
$faces = @("sky512_bk.png", "sky512_dn.png", "sky512_ft.png", "sky512_lf.png", "sky512_rt.png", "sky512_up.png")

foreach ($f in $faces) {
    $bmp = New-Object System.Drawing.Bitmap(512, 512)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $bgBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(10, 10, 20))
    $g.FillRectangle($bgBrush, 0, 0, 512, 512)
    
    # Draw stars
    $starBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
    for ($i = 0; $i -lt 400; $i++) {
        $x = $rand.Next(0, 512)
        $y = $rand.Next(0, 512)
        $size = $rand.Next(1, 3)
        $g.FillRectangle($starBrush, $x, $y, $size, $size)
    }
    
    $bmp.Save((Join-Path $starryDir $f), [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $bmp.Dispose()
}

Compress-Archive -Path "$starryDir\*" -DestinationPath "c:\Users\justzipka\Desktop\fluxtrapbootstraper\library\skies\starry_night.zip" -Force
Remove-Item -Path $starryDir -Recurse -Force

# --- SYNTHWAVE ---
Write-Host "Generating Synthwave..."
$synthDir = Join-Path $tempDir "synthwave"
New-Item -ItemType Directory -Path $synthDir -Force | Out-Null

$darkBlue = [System.Drawing.Color]::FromArgb(20, 10, 40)
$magenta = [System.Drawing.Color]::FromArgb(255, 0, 255)
$cyan = [System.Drawing.Color]::FromArgb(0, 255, 255)

# Up, Left, Right, Back = Solid Dark Blue
Create-SolidColor (Join-Path $synthDir "sky512_up.png") $darkBlue
Create-SolidColor (Join-Path $synthDir "sky512_lf.png") $darkBlue
Create-SolidColor (Join-Path $synthDir "sky512_rt.png") $darkBlue
Create-SolidColor (Join-Path $synthDir "sky512_bk.png") $darkBlue

# Down = Grid
$bmpDn = New-Object System.Drawing.Bitmap(512, 512)
$gDn = [System.Drawing.Graphics]::FromImage($bmpDn)
$gDn.FillRectangle((New-Object System.Drawing.SolidBrush($darkBlue)), 0, 0, 512, 512)
$pen = New-Object System.Drawing.Pen($magenta, 2)
for ($i = 0; $i -le 512; $i += 64) {
    $gDn.DrawLine($pen, $i, 0, $i, 512)
    $gDn.DrawLine($pen, 0, $i, 512, $i)
}
$bmpDn.Save((Join-Path $synthDir "sky512_dn.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$gDn.Dispose(); $bmpDn.Dispose()

# Front = Sun
$bmpFt = New-Object System.Drawing.Bitmap(512, 512)
$gFt = [System.Drawing.Graphics]::FromImage($bmpFt)
$gFt.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$gFt.FillRectangle((New-Object System.Drawing.SolidBrush($darkBlue)), 0, 0, 512, 512)

# Draw sun (yellow/pink gradient simulate by drawing slices)
$sunBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 100, 150))
$gFt.FillEllipse($sunBrush, 128, 128, 256, 256)

# Draw scanlines over the bottom half of the sun
$bgBrush = New-Object System.Drawing.SolidBrush($darkBlue)
for ($y = 256; $y -lt 384; $y += 12) {
    $gFt.FillRectangle($bgBrush, 128, $y, 256, 4)
}

$bmpFt.Save((Join-Path $synthDir "sky512_ft.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$gFt.Dispose(); $bmpFt.Dispose()

Compress-Archive -Path "$synthDir\*" -DestinationPath "c:\Users\justzipka\Desktop\fluxtrapbootstraper\library\skies\synthwave.zip" -Force
Remove-Item -Path $synthDir -Recurse -Force

Write-Host "Done!"
