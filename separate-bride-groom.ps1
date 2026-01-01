# Script to separate bride and groom images
# This script helps organize images into bride and groom folders

$sourceAlbums = @(
    "images\albums\traditional",
    "images\albums\candid"
)

$brideFolder = "images\albums\bride"
$groomFolder = "images\albums\groom"

# Create folders if they don't exist
if (-not (Test-Path $brideFolder)) {
    New-Item -ItemType Directory -Path $brideFolder -Force | Out-Null
}
if (-not (Test-Path $groomFolder)) {
    New-Item -ItemType Directory -Path $groomFolder -Force | Out-Null
}

Write-Host "Separating bride and groom images..." -ForegroundColor Green
Write-Host "This script uses filename patterns to identify images." -ForegroundColor Yellow
Write-Host ""

$brideCount = 0
$groomCount = 0
$processedCount = 0

# Keywords that might indicate bride or groom in filenames
# Adjust these based on your actual filename patterns
$brideKeywords = @("bride", "swathi", "female", "woman", "lady", "girl")
$groomKeywords = @("groom", "prabhu", "male", "man", "boy")

foreach ($albumPath in $sourceAlbums) {
    if (Test-Path $albumPath) {
        Write-Host "Processing: $albumPath" -ForegroundColor Cyan
        $images = Get-ChildItem -Path $albumPath -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|JPG|JPEG)$' }
        
        foreach ($image in $images) {
            $fileName = $image.Name.ToLower()
            $isBride = $false
            $isGroom = $false
            
            # Check for bride keywords
            foreach ($keyword in $brideKeywords) {
                if ($fileName -like "*$keyword*") {
                    $isBride = $true
                    break
                }
            }
            
            # Check for groom keywords
            if (-not $isBride) {
                foreach ($keyword in $groomKeywords) {
                    if ($fileName -like "*$keyword*") {
                        $isGroom = $true
                        break
                    }
                }
            }
            
            # If identified, copy to appropriate folder
            if ($isBride) {
                $destination = Join-Path $brideFolder $image.Name
                Copy-Item -Path $image.FullName -Destination $destination -Force
                $brideCount++
            } elseif ($isGroom) {
                $destination = Join-Path $groomFolder $image.Name
                Copy-Item -Path $image.FullName -Destination $destination -Force
                $groomCount++
            }
            
            $processedCount++
            
            if ($processedCount % 100 -eq 0) {
                Write-Host "Processed $processedCount images..." -ForegroundColor Gray
            }
        }
    }
}

Write-Host ""
Write-Host "Separation complete!" -ForegroundColor Green
Write-Host "Bride images: $brideCount" -ForegroundColor Cyan
Write-Host "Groom images: $groomCount" -ForegroundColor Cyan
Write-Host "Total processed: $processedCount" -ForegroundColor Cyan
Write-Host ""
Write-Host "Note: Many images may not have been categorized if filenames don't contain keywords." -ForegroundColor Yellow
Write-Host "You may need to manually review and move images to the appropriate folders." -ForegroundColor Yellow

# Generate summary
$summary = @{
    bride = $brideCount
    groom = $groomCount
    totalProcessed = $processedCount
}

$summary | ConvertTo-Json | Out-File -FilePath "images\bride-groom-summary.json" -Encoding UTF8

