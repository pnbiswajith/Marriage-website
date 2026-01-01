# Image Processing Script
# Removes duplicates and organizes images into albums

$sourceFolders = @(
    "Candid Photo 1",
    "Candid Photo 2",
    "trad2",
    "Traditional pics\Traditional Photo 1"
)

$albums = @{
    "ceremony" = "images\albums\ceremony"
    "reception" = "images\albums\reception"
    "couple-portraits" = "images\albums\couple-portraits"
    "traditional" = "images\albums\traditional"
    "candid" = "images\albums\candid"
}

$imageHashes = @{}
$duplicateCount = 0
$processedCount = 0
$albumMapping = @{
    "Traditional pics" = "traditional"
    "trad2" = "traditional"
    "Candid Photo" = "candid"
}

Write-Host "Starting image processing..." -ForegroundColor Green

# Process each source folder
foreach ($folder in $sourceFolders) {
    if (Test-Path $folder) {
        Write-Host "Processing folder: $folder" -ForegroundColor Yellow
        
        # Determine album based on folder name
        $albumName = "candid"
        if ($folder -like "*Traditional*" -or $folder -like "*trad*") {
            $albumName = "traditional"
        } elseif ($folder -like "*Candid*") {
            $albumName = "candid"
        }
        
        $albumPath = $albums[$albumName]
        $files = Get-ChildItem -Path $folder -Recurse -File -Include *.JPG,*.jpg,*.jpeg,*.JPEG
        
        foreach ($file in $files) {
            try {
                # Calculate MD5 hash
                $hash = (Get-FileHash -Path $file.FullName -Algorithm MD5).Hash
                
                if (-not $imageHashes.ContainsKey($hash)) {
                    # New unique image
                    $imageHashes[$hash] = $true
                    $newFileName = "{0:D6}_{1}" -f $processedCount, $file.Name
                    $destination = Join-Path $albumPath $newFileName
                    Copy-Item -Path $file.FullName -Destination $destination -Force
                    $processedCount++
                    
                    if ($processedCount % 100 -eq 0) {
                        Write-Host "Processed $processedCount images..." -ForegroundColor Cyan
                    }
                } else {
                    # Duplicate found
                    $duplicateCount++
                }
            } catch {
                Write-Host "Error processing $($file.Name): $_" -ForegroundColor Red
            }
        }
    } else {
        Write-Host "Folder not found: $folder" -ForegroundColor Red
    }
}

Write-Host "`nProcessing complete!" -ForegroundColor Green
Write-Host "Total unique images: $processedCount" -ForegroundColor Cyan
Write-Host "Duplicates removed: $duplicateCount" -ForegroundColor Yellow

# Generate summary JSON
$summary = @{
    totalImages = $processedCount
    duplicatesRemoved = $duplicateCount
    albums = @{}
}

foreach ($album in $albums.Keys) {
    $albumPath = $albums[$album]
    if (Test-Path $albumPath) {
        $count = (Get-ChildItem -Path $albumPath -File).Count
        $summary.albums[$album] = $count
    }
}

$summary | ConvertTo-Json -Depth 3 | Out-File -FilePath "images\album-summary.json" -Encoding UTF8
Write-Host "Summary saved to images\album-summary.json" -ForegroundColor Green

