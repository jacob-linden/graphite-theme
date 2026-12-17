# SPDX-License-Identifier: GPL-3.0-only
# Run in a patched, disposable Windows checkout after npm ci.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$icons = (Get-Item -LiteralPath 'src-tauri/icons').FullName
$cli = (Get-Item -LiteralPath 'node_modules/.bin/tauri.cmd').FullName
function Convert-GraphiteIcon([string]$name) {
    $file = Join-Path $icons $name
    $source = [Drawing.Bitmap]::new($file)
    $image = [Drawing.Bitmap]::new($source.Width, $source.Height)
    $graphics = [Drawing.Graphics]::FromImage($image)
    $attributes = [Drawing.Imaging.ImageAttributes]::new()
    try {
        $matrix = [Drawing.Imaging.ColorMatrix]::new()
        $matrix.Matrix00 = $matrix.Matrix01 = $matrix.Matrix02 = 0.2126
        $matrix.Matrix10 = $matrix.Matrix11 = $matrix.Matrix12 = 0.7152
        $matrix.Matrix20 = $matrix.Matrix21 = $matrix.Matrix22 = 0.0722
        $attributes.SetColorMatrix($matrix)
        $rect = [Drawing.Rectangle]::new(0,0,$source.Width,$source.Height)
        $graphics.DrawImage($source,$rect,0,0,$source.Width,$source.Height,[Drawing.GraphicsUnit]::Pixel,$attributes)
        $source.Dispose()
        $image.Save($file,[Drawing.Imaging.ImageFormat]::Png)
    } finally {
        $graphics.Dispose()
        $attributes.Dispose()
        $image.Dispose()
        $source.Dispose()
    }
}
foreach ($name in 'icon.png','app-icon.png','tray-icon-light.png','tray-icon-dark.png') {
    Convert-GraphiteIcon $name
}
$output = Join-Path $icons 'graphite-output'
& $cli icon (Join-Path $icons 'icon.png') -o $output
if ($LASTEXITCODE) { throw 'Tauri icon generation failed' }
foreach ($name in 'icon.ico','32x32.png','64x64.png','128x128.png','128x128@2x.png') {
    Copy-Item -LiteralPath (Join-Path $output $name) -Destination (Join-Path $icons $name)
}
