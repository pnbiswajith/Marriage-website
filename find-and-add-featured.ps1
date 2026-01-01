# Script to find and add featured images
# This will help identify the two featured images based on descriptions

$sourceFolders = @(
    "Candid Photo 1",
    "Candid Photo 2",
    "trad2",
    "Traditional pics\Traditional Photo 1"
)

$featuredFolder = "images\albums\featured"

Write-Host "Searching for featured images..." -ForegroundColor Green
Write-Host ""
Write-Host "Looking for images matching these descriptions:" -ForegroundColor Yellow
Write-Host "1. Close-up of bride and groom with Namaste gesture, red saree, gold jewelry" -ForegroundColor White
Write-Host "2. Full-length portrait of couple standing, pink saree, cream sherwani" -ForegroundColor White
Write-Host ""

# Get a sample of images to help identify
$sampleImages = @()
foreach ($folder in $sourceFolders) {
    if (Test-Path $folder) {
        $images = Get-ChildItem -Path $folder -Recurse -File -Include *.JPG,*.jpg,*.jpeg,*.JPEG | Select-Object -First 5
        foreach ($img in $images) {
            $sampleImages += @{
                Path = $img.FullName
                Name = $img.Name
                Folder = $folder
            }
        }
    }
}

Write-Host "Sample images from your folders:" -ForegroundColor Cyan
Write-Host "Please identify the two featured images from your collection." -ForegroundColor Yellow
Write-Host ""
Write-Host "To add featured images manually:" -ForegroundColor Green
Write-Host "1. Open Windows Explorer" -ForegroundColor White
Write-Host "2. Navigate to your image folders" -ForegroundColor White
Write-Host "3. Find the two images:" -ForegroundColor White
Write-Host "   - Close-up of bride and groom (red saree, gold jewelry)" -ForegroundColor Gray
Write-Host "   - Full-length couple portrait (pink saree, cream sherwani)" -ForegroundColor Gray
Write-Host "4. Copy them to: $featuredFolder" -ForegroundColor White
Write-Host ""
Write-Host "Or use PowerShell:" -ForegroundColor Cyan
Write-Host '  Copy-Item "C:\path\to\image1.JPG" "$featuredFolder\"' -ForegroundColor White
Write-Host '  Copy-Item "C:\path\to\image2.JPG" "$featuredFolder\"' -ForegroundColor White
Write-Host ""
Write-Host "After adding images, run: .\generate-image-manifest.ps1" -ForegroundColor Yellow

# Check current featured folder
if (Test-Path $featuredFolder) {
    $current = Get-ChildItem -Path $featuredFolder -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|JPG|JPEG)$' }
    if ($current.Count -gt 0) {
        Write-Host ""
        Write-Host "Current featured images ($($current.Count)):" -ForegroundColor Green
        $current | ForEach-Object {
            Write-Host "  - $($_.Name)" -ForegroundColor Gray
        }
    }
}

