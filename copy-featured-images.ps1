# Script to help identify and copy featured images
# This script will help you find and copy the two featured images

Write-Host "Featured Images Setup" -ForegroundColor Green
Write-Host ""
Write-Host "To add the two featured images:" -ForegroundColor Yellow
Write-Host "1. Find the images in your source folders (Candid Photo 1, Candid Photo 2, trad2, Traditional pics)" -ForegroundColor White
Write-Host "2. Copy them to: images\albums\featured\" -ForegroundColor White
Write-Host ""
Write-Host "You can manually copy images using:" -ForegroundColor Cyan
Write-Host '  Copy-Item "path\to\image.JPG" "images\albums\featured\"' -ForegroundColor White
Write-Host ""
Write-Host "Or use Windows Explorer to drag and drop images into the featured folder." -ForegroundColor White
Write-Host ""
Write-Host "After adding images, run: .\generate-image-manifest.ps1" -ForegroundColor Yellow

# Check if featured folder exists
$featuredFolder = "images\albums\featured"
if (Test-Path $featuredFolder) {
    $currentImages = Get-ChildItem -Path $featuredFolder -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|JPG|JPEG)$' }
    if ($currentImages.Count -gt 0) {
        Write-Host "Current featured images: $($currentImages.Count)" -ForegroundColor Green
        $currentImages | ForEach-Object {
            Write-Host "  - $($_.Name)" -ForegroundColor Gray
        }
    } else {
        Write-Host "No featured images found. Please add images to: $featuredFolder" -ForegroundColor Yellow
    }
} else {
    Write-Host "Featured folder created: $featuredFolder" -ForegroundColor Green
}

