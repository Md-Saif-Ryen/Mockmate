Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Resetting Database..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Stop any running processes
Write-Host "`n1. Stopping Node processes..." -ForegroundColor Yellow
Get-Process node -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 1

# Delete database
Write-Host "`n2. Deleting database file..." -ForegroundColor Yellow
if (Test-Path "prisma\dev.db") {
    Remove-Item "prisma\dev.db" -Force
    Write-Host "✓ Database deleted" -ForegroundColor Green
} else {
    Write-Host "! Database not found" -ForegroundColor Yellow
}

# Delete migrations
Write-Host "`n3. Deleting migrations folder..." -ForegroundColor Yellow
if (Test-Path "prisma\migrations") {
    Remove-Item "prisma\migrations" -Recurse -Force
    Write-Host "✓ Migrations deleted" -ForegroundColor Green
} else {
    Write-Host "! Migrations not found" -ForegroundColor Yellow
}

# Run migrate reset
Write-Host "`n4. Running migrate reset..." -ForegroundColor Yellow
npx prisma migrate reset --force

# Create fresh migration
Write-Host "`n5. Creating fresh migration..." -ForegroundColor Yellow
npx prisma migrate dev --name init

# Generate client
Write-Host "`n6. Generating Prisma client..." -ForegroundColor Yellow
npx prisma generate

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "✓ Database reset complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "`nRun 'npm run dev' to start the server`n" -ForegroundColor Yellow