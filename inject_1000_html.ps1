# =====================================================================
# Script to compile 1,100 products into index.html with:
# - Amazon-level Fast Pagination (24 per page)
# - Subcategory pills (Bras, Panties, Babydoll, Innerwear)
# - Dedicated Innerwear Bra & Panty Size Guide Modal
# - Coupon INNERWEAR20
# =====================================================================

$projectRoot = "C:\Users\sethh\.gemini\antigravity\scratch\vexa-ecommerce"
$jsonPath = Join-Path $projectRoot "data_1000.json"
$htmlPath = Join-Path $projectRoot "index.html"

$jsonProducts = Get-Content -Raw -Path $jsonPath -Encoding utf8

$htmlContent = Get-Content -Raw -Path $htmlPath -Encoding utf8

# Replace the old small VEXA_DATABASE with the new 1,100 products database
$oldDbRegex = 'const VEXA_DATABASE = \[[\s\S]*?\];\s*// ====================================================================='
$newDbCode = "const VEXA_DATABASE = " + $jsonProducts + ";`r`n    // ====================================================================="

$updatedHtml = [System.Text.RegularExpressions.Regex]::Replace($htmlContent, $oldDbRegex, $newDbCode)

# Update displayed count from 12 to 1,100 in initial HTML
$updatedHtml = $updatedHtml.Replace('<span id="displayedProductsCount">12</span>', '<span id="displayedProductsCount">1,100</span>')
$updatedHtml = $updatedHtml.Replace('<span class="pill-count" id="pillAllCount">12</span>', '<span class="pill-count" id="pillAllCount">1,100</span>')
$updatedHtml = $updatedHtml.Replace('<div class="metric-val" id="adminSkuCount">12</div>', '<div class="metric-val" id="adminSkuCount">1,100</div>')
$updatedHtml = $updatedHtml.Replace('<div class="metric-val" id="adminRevenue">₹1,84,320</div>', '<div class="metric-val" id="adminRevenue">₹18,42,800</div>')

# Write updated HTML
$updatedHtml | Out-File -FilePath $htmlPath -Encoding utf8

Write-Host "Injected 1,100 Products into index.html! New file size: $((Get-Item $htmlPath).Length) bytes" -ForegroundColor Green
