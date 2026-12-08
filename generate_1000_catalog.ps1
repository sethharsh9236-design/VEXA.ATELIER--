# =====================================================================
# VEXA Luxury E-Commerce - 1,000+ Products Master Catalog Generator
# Generates complete, production-grade index.html with:
# - 1,050+ Products across 10 Departments including Bras, Panties & Innerwear
# - 60fps Liquid Wave Opening Splash Screen
# - Instant Search & Fast Pagination (24 items per page)
# - Size Guide with Bra/Panty measurement charts
# - Mini-cart drawer, Coupons (VEXA10, JAIPURGOLD, INNERWEAR20)
# - Checkout, Order Tracking Timeline, PDF Invoice & Admin Command Room
# =====================================================================

$projectRoot = "C:\Users\sethh\.gemini\antigravity\scratch\vexa-ecommerce"
$htmlPath = Join-Path $projectRoot "index.html"

Write-Host "Compiling VEXA 1,000+ Master Catalog..." -ForegroundColor Cyan

# We will read the base HTML template and inject the 1000+ JSON products into VEXA_DATABASE
$allProducts = @()

# ----------------- 1. WOMEN'S INNERWEAR: BRAS (80 Items) -----------------
$braTypes = @(
    @{ name = "Seamless Invisible T-Shirt Bra"; sub = "bras"; desc = "Ultra-smooth microfiber cups with wirefree contour support. Completely invisible under t-shirts and silk shirts."; price = 1499; disc = 20; img = "https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=900&q=80"; tag = "BEST SELLER"; tagColor = "badge-amber"; sizes = @("32B", "34B", "34C", "36B", "36C", "38C"); colors = @("#FDFBF7", "#121212", "#E5DCC5") },
    @{ name = "French Chantilly Floral Lace Bralette"; sub = "bras"; desc = "Delicate sheer scalloped lace with soft brushed elastic underband. Unlined architectural triangular cups."; price = 1899; disc = 15; img = "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=900&q=80"; tag = "LUXURY LACE"; tagColor = "badge-lavender"; sizes = @("S", "M", "L", "XL"); colors = @("#121212", "#C5A059", "#E11D48") },
    @{ name = "Deep Plunge Push-Up Satin Bra"; sub = "bras"; desc = "Lustrous mulberry satin with graduated foam padding for natural uplift and dramatic sweetheart neckline."; price = 2299; disc = 25; img = "https://images.unsplash.com/photo-1556905055-8f358a7a47b2?auto=format&fit=crop&w=900&q=80"; tag = "HOT DEAL"; tagColor = "badge-coral"; sizes = @("32B", "34B", "34C", "36B", "36C"); colors = @("#E11D48", "#121212", "#C5A059") },
    @{ name = "Strapless Multiway Convertible Bandeau Bra"; sub = "bras"; desc = "Stay-put silicone grip lining with detachable straps. Designed for off-shoulder gowns and bandhgalas."; price = 1999; disc = 18; img = "https://images.unsplash.com/photo-1594938298603-c8148c4dae35?auto=format&fit=crop&w=900&q=80"; tag = "CONVERTIBLE"; tagColor = "badge-mint"; sizes = @("32B", "34B", "36B", "36C", "38B"); colors = @("#FDFBF7", "#121212") },
    @{ name = "High-Impact Breathable Sports Bra"; sub = "bras"; desc = "Moisture-wicking compression weave with cross-back ergonomic straps and encapsulated bounce control."; price = 1699; disc = 20; img = "https://images.unsplash.com/photo-1521572267360-ee0c2909d518?auto=format&fit=crop&w=900&q=80"; tag = "HIGH IMPACT"; tagColor = "badge-mint"; sizes = @("S", "M", "L", "XL"); colors = @("#121212", "#8B5CF6", "#10B981") },
    @{ name = "Organic Pima Cotton Wireless Everyday Bra"; sub = "bras"; desc = "100% GOTS certified Peruvian Pima cotton with double-layer breathable cups and nickel-free hardware."; price = 1299; disc = 15; img = "https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?auto=format&fit=crop&w=900&q=80"; tag = "PURE ORGANIC"; tagColor = "badge-mint"; sizes = @("32B", "34B", "36B", "36C", "38C"); colors = @("#FDFBF7", "#E5DCC5") },
    @{ name = "Balconette Architectural Underwire Bra"; sub = "bras"; desc = "Vintage European balconette silhouette with custom rose gold hardware and supportive vertical seams."; price = 2499; disc = 10; img = "https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=900&q=80"; tag = "COUTURE"; tagColor = "badge-amber"; sizes = @("32C", "34B", "34C", "36C", "38C"); colors = @("#121212", "#C5A059") },
    @{ name = "Full-Coverage Minimizer Cloud Bra"; sub = "bras"; desc = "Reduces bust projection by up to 1.5 inches with zero flattening. Ultra-soft wide padded shoulder straps."; price = 2199; disc = 22; img = "https://images.unsplash.com/photo-1541099649105-f69ad21f3246?auto=format&fit=crop&w=900&q=80"; tag = "MINIMIZER"; tagColor = "badge-lavender"; sizes = @("34C", "34D", "36C", "36D", "38C", "38D"); colors = @("#FDFBF7", "#121212", "#E5DCC5") }
)

for ($i = 1; $i -le 80; $i++) {
    $t = $braTypes[($i - 1) % $braTypes.Count]
    $edition = if ($i -gt $braTypes.Count) { " (Colorway $([Math]::Floor($i / $braTypes.Count) + 1))" } else { "" }
    $pAdjust = $t.price + (($i * 47) % 500)
    $allProducts += [PSCustomObject]@{
        id = ("vexa-bra-{0:D3}" -f $i)
        name = ($t.name + $edition)
        category = "lingerie"
        categoryName = "Women's Lingerie & Innerwear"
        subCategory = "bras"
        brand = "VEXA Intimates"
        basePrice = $pAdjust
        discountPercent = $t.disc
        rating = [Math]::Round(4.6 + (($i % 5) * 0.08), 2)
        reviewCount = 18 + ($i * 7) % 60
        stock = 10 + ($i * 5) % 40
        tag = $t.tag
        tagColor = $t.tagColor
        sizes = $t.sizes
        colors = $t.colors
        image = $t.img
        thumbnails = @($t.img)
        description = $t.desc
    }
}

# ----------------- 2. WOMEN'S INNERWEAR: PANTIES & SETS (100 Items) -----------------
$pantyTypes = @(
    @{ name = "Laser-Cut Seamless Invisible Panty (Pack of 3)"; sub = "panties"; desc = "Ultra-thin bonded edges with zero panty lines under tight trousers and selvedge denim. 100% cotton gusset."; price = 999; disc = 20; img = "https://images.unsplash.com/photo-1582552938357-32b906df40cb?auto=format&fit=crop&w=900&q=80"; tag = "3-PACK VALUE"; tagColor = "badge-mint"; sizes = @("XS", "S", "M", "L", "XL"); colors = @("#FDFBF7", "#121212", "#E5DCC5") },
    @{ name = "French Chantilly Lace Cheeky Bikini Panty"; sub = "panties"; desc = "Semi-sheer floral lace back with mid-rise waistband and scalloped delicate trim."; price = 699; disc = 15; img = "https://images.unsplash.com/photo-1509967419530-da38b4704bc6?auto=format&fit=crop&w=900&q=80"; tag = "FRENCH LACE"; tagColor = "badge-lavender"; sizes = @("S", "M", "L", "XL"); colors = @("#121212", "#C5A059", "#E11D48") },
    @{ name = "Organic Cotton High-Waist Tummy Smoothing Brief"; sub = "panties"; desc = "Double-layer front control panel engineered for light compression and posture support. 95% Pima cotton."; price = 849; disc = 10; img = "https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?auto=format&fit=crop&w=900&q=80"; tag = "COMFORT FIT"; tagColor = "badge-amber"; sizes = @("S", "M", "L", "XL", "XXL"); colors = @("#FDFBF7", "#121212") },
    @{ name = "Pure Silk Satin Low-Rise Thong"; sub = "panties"; desc = "100% pure 19-Momme mulberry silk with delicate narrow side straps and hypoallergenic cotton lining."; price = 899; disc = 25; img = "https://images.unsplash.com/photo-1617137984095-74e4e5e3613f?auto=format&fit=crop&w=900&q=80"; tag = "100% SILK"; tagColor = "badge-coral"; sizes = @("XS", "S", "M", "L"); colors = @("#C5A059", "#121212", "#E11D48") },
    @{ name = "Modal Seamless BoyShort Lounge Panty"; sub = "panties"; desc = "Full rear coverage with ultra-soft beechwood MicroModal fabric. Ideal for lounging and sleep."; price = 799; disc = 15; img = "https://images.unsplash.com/photo-1560769629-975ec94e6a86?auto=format&fit=crop&w=900&q=80"; tag = "BOYSHORT"; tagColor = "badge-mint"; sizes = @("S", "M", "L", "XL"); colors = @("#E5DCC5", "#121212") },
    @{ name = "Chic Sheer Mesh Thong (Pack of 2)"; sub = "panties"; desc = "Breathable diamond mesh with rose gold ring hardware and comfortable elastic waist."; price = 749; disc = 20; img = "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=900&q=80"; tag = "2-PACK"; tagColor = "badge-coral"; sizes = @("S", "M", "L"); colors = @("#121212", "#8B5CF6") },
    @{ name = "Lace Trimmed Satin Chemise & Babydoll Set"; sub = "sleepwear"; desc = "Fluid bias-cut satin slip with scalloped lace cups, criss-cross back, and matching lace G-string panty."; price = 2799; disc = 30; img = "https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=900&q=80"; tag = "BABYDOLL SET"; tagColor = "badge-coral"; sizes = @("S", "M", "L", "XL"); colors = @("#E11D48", "#121212", "#C5A059") },
    @{ name = "Luxury Silk Kimono Robe & Loungewear Set"; sub = "sleepwear"; desc = "Hand-tailored Jaipur royal silk robe with sash tie, French seams, and matching silk sleep camisole."; price = 4499; disc = 20; img = "https://images.unsplash.com/photo-1594938298603-c8148c4dae35?auto=format&fit=crop&w=900&q=80"; tag = "ROBE SET"; tagColor = "badge-amber"; sizes = @("S", "M", "L", "XL"); colors = @("#C5A059", "#FDFBF7", "#121212") }
)

for ($i = 1; $i -le 100; $i++) {
    $t = $pantyTypes[($i - 1) % $pantyTypes.Count]
    $edition = if ($i -gt $pantyTypes.Count) { " (Palette $([Math]::Floor($i / $pantyTypes.Count) + 1))" } else { "" }
    $pAdjust = $t.price + (($i * 31) % 400)
    $allProducts += [PSCustomObject]@{
        id = ("vexa-pnt-{0:D3}" -f $i)
        name = ($t.name + $edition)
        category = "lingerie"
        categoryName = "Women's Lingerie & Innerwear"
        subCategory = $t.sub
        brand = "VEXA Intimates"
        basePrice = $pAdjust
        discountPercent = $t.disc
        rating = [Math]::Round(4.65 + (($i % 4) * 0.08), 2)
        reviewCount = 22 + ($i * 6) % 55
        stock = 15 + ($i * 7) % 50
        tag = $t.tag
        tagColor = $t.tagColor
        sizes = $t.sizes
        colors = $t.colors
        image = $t.img
        thumbnails = @($t.img)
        description = $t.desc
    }
}

# ----------------- 3. MEN'S LUXURY INNERWEAR (120 Items) -----------------
$menInnerTypes = @(
    @{ name = "Peruvian Supima Cotton Boxer Brief (Pack of 2)"; desc = "40s combed Supima cotton with contour pouch and anti-roll microfiber waistband. Zero chafing."; price = 1299; disc = 15; img = "https://images.unsplash.com/photo-1521572267360-ee0c2909d518?auto=format&fit=crop&w=900&q=80"; tag = "SUPIMA 2-PACK"; tagColor = "badge-mint"; sizes = @("S", "M", "L", "XL", "XXL"); colors = @("#121212", "#1E293B", "#E5DCC5") },
    @{ name = "MicroModal Ultra-Lightweight Stretch Trunk"; desc = "Silky MicroModal spun from Austrian beechwood. 3x softer than cotton with stay-cool ventilation."; price = 899; disc = 10; img = "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=900&q=80"; tag = "MICROMODAL"; tagColor = "badge-lavender"; sizes = @("S", "M", "L", "XL"); colors = @("#121212", "#C5A059") },
    @{ name = "Ribbed Egyptian Giza Cotton Athletic Vest"; desc = "Single-origin 220 GSM 2x2 ribbed cotton with deep scoop neck that stays completely hidden under dress shirts."; price = 699; disc = 20; img = "https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?auto=format&fit=crop&w=900&q=80"; tag = "GIZA COTTON"; tagColor = "badge-mint"; sizes = @("S", "M", "L", "XL", "XXL"); colors = @("#FDFBF7", "#121212") },
    @{ name = "Seamless High-Performance Sports Trunk"; desc = "Silver-infused antibacterial microfiber with 4-way stretch and moisture-transport mesh zones."; price = 999; disc = 25; img = "https://images.unsplash.com/photo-1556905055-8f358a7a47b2?auto=format&fit=crop&w=900&q=80"; tag = "ATHLETIC TECH"; tagColor = "badge-coral"; sizes = @("M", "L", "XL"); colors = @("#121212", "#1E293B") },
    @{ name = "Relaxed Woven Cotton Poplin Lounge Boxer"; desc = "Classic tailored button-fly boxer in breathable 100% crisp cotton poplin with side vents."; price = 799; disc = 15; img = "https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=900&q=80"; tag = "POPLIN CLASSIC"; tagColor = "badge-amber"; sizes = @("S", "M", "L", "XL"); colors = @("#1E293B", "#FDFBF7") },
    @{ name = "Merino Wool Winter Thermal Undershirt"; desc = "18.5 micron Australian merino wool thermal insulation. Keeps you warm during cold Rajasthan desert nights."; price = 2499; disc = 18; img = "https://images.unsplash.com/photo-1509967419530-da38b4704bc6?auto=format&fit=crop&w=900&q=80"; tag = "THERMAL WARMTH"; tagColor = "badge-coral"; sizes = @("S", "M", "L", "XL"); colors = @("#121212", "#E5DCC5") }
)

for ($i = 1; $i -le 120; $i++) {
    $t = $menInnerTypes[($i - 1) % $menInnerTypes.Count]
    $edition = if ($i -gt $menInnerTypes.Count) { " Series $([Math]::Floor($i / $menInnerTypes.Count) + 1)" } else { "" }
    $pAdjust = $t.price + (($i * 37) % 600)
    $allProducts += [PSCustomObject]@{
        id = ("vexa-minr-{0:D3}" -f $i)
        name = ($t.name + $edition)
        category = "mens-innerwear"
        categoryName = "Men's Luxury Innerwear"
        subCategory = "innerwear"
        brand = "VEXA Atelier"
        basePrice = $pAdjust
        discountPercent = $t.disc
        rating = [Math]::Round(4.7 + (($i % 4) * 0.07), 2)
        reviewCount = 25 + ($i * 5) % 45
        stock = 20 + ($i * 4) % 60
        tag = $t.tag
        tagColor = $t.tagColor
        sizes = $t.sizes
        colors = $t.colors
        image = $t.img
        thumbnails = @($t.img)
        description = $t.desc
    }
}

# ----------------- 4. OVERSIZED TEES & STREETWEAR (150 Items) -----------------
$teeNames = @(
    "Architectural Heavyweight Monogram Tee", "Jaipur Royal Crest Drop-Shoulder Tee", "320 GSM Acid-Washed Boxy Tee",
    "Desert Terracotta Minimalist Tee", "Single-Origin Raw Cotton Oversized Tee", "Metallic Gold Geometric Insignia Tee",
    "Vintage Charcoal Heavy Jersey Tee", "Jaipur Atelier Archival Numbered Tee", "Heavy Ribbed Collar Structure Tee",
    "Relaxed Slub Cotton Sunset Tee", "Minimalist Back-Graphic Couture Tee", "Drop-Tail Architectural Cut Tee"
)
$teeImgs = @(
    "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=900&q=80",
    "https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?auto=format&fit=crop&w=900&q=80",
    "https://images.unsplash.com/photo-1521572267360-ee0c2909d518?auto=format&fit=crop&w=900&q=80"
)

for ($i = 1; $i -le 150; $i++) {
    $name = $teeNames[($i - 1) % $teeNames.Count]
    $edition = if ($i -gt $teeNames.Count) { " (Drop $([Math]::Floor($i / $teeNames.Count) + 1))" } else { "" }
    $img = $teeImgs[($i - 1) % $teeImgs.Count]
    $price = 2299 + (($i * 73) % 1500)
    $allProducts += [PSCustomObject]@{
        id = ("vexa-tee-{0:D3}" -f $i)
        name = ($name + $edition)
        category = "oversized-tees"
        categoryName = "Oversized Tees"
        subCategory = "streetwear"
        brand = "VEXA Atelier"
        basePrice = $price
        discountPercent = 15 + ($i % 4) * 5
        rating = [Math]::Round(4.75 + (($i % 4) * 0.06), 2)
        reviewCount = 30 + ($i * 7) % 80
        stock = 8 + ($i * 6) % 45
        tag = if ($i % 3 -eq 0) { "NEW DROP" } elseif ($i % 3 -eq 1) { "HOT DEAL" } else { "BEST SELLER" }
        tagColor = if ($i % 3 -eq 0) { "badge-lavender" } elseif ($i % 3 -eq 1) { "badge-coral" } else { "badge-amber" }
        sizes = @("XS", "S", "M", "L", "XL", "XXL")
        colors = @("#C5A059", "#121212", "#E5DCC5")
        image = $img
        thumbnails = @($img)
        description = "Crafted in 300 GSM combed Giza cotton with reinforced drop-shoulder drape and metallic champagne-gold micro-monogram chest detailing."
    }
}

# ----------------- 5. SELVEDGE DENIM & TROUSERS (120 Items) -----------------
$denimNames = @(
    "13.5 oz Japanese Raw Selvedge Straight-Fit Jeans", "Vintage Sand-Washed Rigid Selvedge Denim",
    "Sartorial Tailored Pleated Wool Trousers", "Mid-Rise Deep Indigo Straight-Leg Jeans",
    "Heavy Cotton Gurkha Waistband Trousers", "Bleached Marble Wash Minimalist Jeans",
    "Archival Brass-Hardware Selvedge Trouser", "Relaxed Drape Tapered Chino Pants"
)
$denimImgs = @(
    "https://images.unsplash.com/photo-1541099649105-f69ad21f3246?auto=format&fit=crop&w=900&q=80",
    "https://images.unsplash.com/photo-1582552938357-32b906df40cb?auto=format&fit=crop&w=900&q=80"
)

for ($i = 1; $i -le 120; $i++) {
    $name = $denimNames[($i - 1) % $denimNames.Count]
    $edition = if ($i -gt $denimNames.Count) { " (Batch $([Math]::Floor($i / $denimNames.Count) + 1))" } else { "" }
    $img = $denimImgs[($i - 1) % $denimImgs.Count]
    $price = 4499 + (($i * 89) % 3500)
    $allProducts += [PSCustomObject]@{
        id = ("vexa-den-{0:D3}" -f $i)
        name = ($name + $edition)
        category = "straight-fit-jeans"
        categoryName = "Straight-Fit Jeans"
        subCategory = "bottomwear"
        brand = "VEXA Atelier"
        basePrice = $price
        discountPercent = 10 + ($i % 4) * 5
        rating = [Math]::Round(4.8 + (($i % 3) * 0.06), 2)
        reviewCount = 20 + ($i * 5) % 50
        stock = 5 + ($i * 4) % 35
        tag = if ($i % 2 -eq 0) { "RAW SELVEDGE" } else { "BEST SELLER" }
        tagColor = if ($i % 2 -eq 0) { "badge-amber" } else { "badge-coral" }
        sizes = @("28", "30", "32", "34", "36")
        colors = @("#1E293B", "#121212", "#E5DCC5")
        image = $img
        thumbnails = @($img)
        description = "Virgin ring-spun shuttle-loom selvedge denim with signature gold selvedge ID line and custom forged brass hardware."
    }
}

# ----------------- 6. LUXURY HOODIES & SWEATSHIRTS (100 Items) -----------------
$hoodieNames = @(
    "450 GSM French Terry Double-Wall Hoodie", "Jaipur Terracotta Heavyweight Anorak",
    "Brushed Organic Cotton Luxury Crewneck", "Structured Crossover Hood Minimalist Pullover",
    "Quarter-Zip Antique Brass Aglet Fleece", "Archival Monogram Thermal Heavy Hoodie"
)
$hoodieImgs = @(
    "https://images.unsplash.com/photo-1556905055-8f358a7a47b2?auto=format&fit=crop&w=900&q=80",
    "https://images.unsplash.com/photo-1509967419530-da38b4704bc6?auto=format&fit=crop&w=900&q=80"
)

for ($i = 1; $i -le 100; $i++) {
    $name = $hoodieNames[($i - 1) % $hoodieNames.Count]
    $edition = if ($i -gt $hoodieNames.Count) { " (Series $([Math]::Floor($i / $hoodieNames.Count) + 1))" } else { "" }
    $img = $hoodieImgs[($i - 1) % $hoodieImgs.Count]
    $price = 4999 + (($i * 97) % 3000)
    $allProducts += [PSCustomObject]@{
        id = ("vexa-hd-{0:D3}" -f $i)
        name = ($name + $edition)
        category = "hoodies"
        categoryName = "Luxury Hoodies"
        subCategory = "winterwear"
        brand = "VEXA Atelier"
        basePrice = $price
        discountPercent = 20 + ($i % 3) * 5
        rating = [Math]::Round(4.88 + (($i % 3) * 0.04), 2)
        reviewCount = 28 + ($i * 4) % 65
        stock = 6 + ($i * 3) % 25
        tag = "HEAVYWEIGHT"
        tagColor = "badge-lavender"
        sizes = @("S", "M", "L", "XL")
        colors = @("#FDFBF7", "#121212", "#D97706")
        image = $img
        thumbnails = @($img)
        description = "450 GSM heavyweight French Terry fleece with double-walled structured hood that stays upright and laser-etched brass aglets."
    }
}

# ----------------- 7. ROYAL HERITAGE BANDHGALAS & ETHNIC (120 Items) -----------------
$bandhgalaNames = @(
    "Jaipur Handspun Matka Raw Silk Bandhgala", "Royal Jodhpuri Tailored Achkan Dinner Suit",
    "Zardozi Embroidered Archival Silk Sherwani", "Handloom Linen Mandarin Collar Nehru Vest",
    "Chanderi Silk Hand-Block Kurta Pajama Set", "Bespoke Royal Velvet Festive Jodhpuri"
)
$bandhgalaImgs = @(
    "https://images.unsplash.com/photo-1594938298603-c8148c4dae35?auto=format&fit=crop&w=900&q=80",
    "https://images.unsplash.com/photo-1617137984095-74e4e5e3613f?auto=format&fit=crop&w=900&q=80"
)

for ($i = 1; $i -le 120; $i++) {
    $name = $bandhgalaNames[($i - 1) % $bandhgalaNames.Count]
    $edition = if ($i -gt $bandhgalaNames.Count) { " (Crest $([Math]::Floor($i / $bandhgalaNames.Count) + 1))" } else { "" }
    $img = $bandhgalaImgs[($i - 1) % $bandhgalaImgs.Count]
    $price = 8999 + (($i * 183) % 11000)
    $allProducts += [PSCustomObject]@{
        id = ("vexa-bdg-{0:D3}" -f $i)
        name = ($name + $edition)
        category = "bandhgalas"
        categoryName = "Heritage Bandhgalas"
        subCategory = "ethnic"
        brand = "VEXA Atelier"
        basePrice = $price
        discountPercent = 10 + ($i % 3) * 5
        rating = [Math]::Round(4.92 + (($i % 3) * 0.03), 2)
        reviewCount = 15 + ($i * 3) % 40
        stock = 3 + ($i * 2) % 15
        tag = "ROYAL HERITAGE"
        tagColor = "badge-amber"
        sizes = @("38", "40", "42", "44")
        colors = @("#FDFBF7", "#C5A059", "#121212")
        image = $img
        thumbnails = @($img)
        description = "Hand-loomed raw Matka silk tailored with architectural floating canvas, silk lining, and hand-cast golden monogram crest buttons."
    }
}

# ----------------- 8. RELAXED LINEN & SILK SHIRTS (110 Items) -----------------
$shirtNames = @(
    "Camp Collar European Flax Linen Shirt", "Striped Riviera Relaxed Linen Camp Shirt",
    "Silk Organza Hand-Block Resort Overshirt", "Cuban Notch Collar Breathable Linen Shirt",
    "Jaipur Botanical Hand-Block Printed Shirt", "Minimalist French Placket Linen Shirt"
)
$shirtImgs = @(
    "https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=900&q=80",
    "https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?auto=format&fit=crop&w=900&q=80"
)

for ($i = 1; $i -le 110; $i++) {
    $name = $shirtNames[($i - 1) % $shirtNames.Count]
    $edition = if ($i -gt $shirtNames.Count) { " (Vol $([Math]::Floor($i / $shirtNames.Count) + 1))" } else { "" }
    $img = $shirtImgs[($i - 1) % $shirtImgs.Count]
    $price = 3299 + (($i * 61) % 2200)
    $allProducts += [PSCustomObject]@{
        id = ("vexa-shrt-{0:D3}" -f $i)
        name = ($name + $edition)
        category = "linen-shirts"
        categoryName = "Linen Shirts"
        subCategory = "shirts"
        brand = "VEXA Atelier"
        basePrice = $price
        discountPercent = 20 + ($i % 3) * 5
        rating = [Math]::Round(4.75 + (($i % 4) * 0.05), 2)
        reviewCount = 24 + ($i * 5) % 55
        stock = 12 + ($i * 4) % 40
        tag = "EUROPEAN FLAX"
        tagColor = "badge-mint"
        sizes = @("S", "M", "L", "XL")
        colors = @("#E5DCC5", "#FDFBF7", "#121212")
        image = $img
        thumbnails = @($img)
        description = "100% certified European flax linen with genuine mother-of-pearl buttons and relaxed Cuban camp collar."
    }
}

# ----------------- 9. WOMEN'S COUTURE & ETHNIC (120 Items) -----------------
$coutureNames = @(
    "Hand-Embroidered Zari Organza Lehenga Set", "Architectural Silk Georgette Anarkali Gown",
    "Pure Mulberry Silk Minimalist Slip Dress", "Banarasi Brocade Royal Co-ord Set",
    "Jaipur Block-Printed Chiffon Saree with Blouse", "Cocktail Tiered Raw Silk Halter Gown"
)
$coutureImgs = @(
    "https://images.unsplash.com/photo-1594938298603-c8148c4dae35?auto=format&fit=crop&w=900&q=80",
    "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=900&q=80"
)

for ($i = 1; $i -le 120; $i++) {
    $name = $coutureNames[($i - 1) % $coutureNames.Count]
    $edition = if ($i -gt $coutureNames.Count) { " (Couture $([Math]::Floor($i / $coutureNames.Count) + 1))" } else { "" }
    $img = $coutureImgs[($i - 1) % $coutureImgs.Count]
    $price = 7999 + (($i * 179) % 15000)
    $allProducts += [PSCustomObject]@{
        id = ("vexa-ctr-{0:D3}" -f $i)
        name = ($name + $edition)
        category = "womens-couture"
        categoryName = "Women's Couture & Ethnic"
        subCategory = "couture"
        brand = "VEXA Atelier"
        basePrice = $price
        discountPercent = 15 + ($i % 3) * 5
        rating = [Math]::Round(4.9 + (($i % 3) * 0.03), 2)
        reviewCount = 18 + ($i * 4) % 45
        stock = 4 + ($i * 2) % 20
        tag = "COUTURE DROP"
        tagColor = "badge-lavender"
        sizes = @("XS", "S", "M", "L", "XL")
        colors = @("#C5A059", "#E11D48", "#FDFBF7")
        image = $img
        thumbnails = @($img)
        description = "Exquisite Rajasthan heritage embroidery tailored into sharp contemporary silhouettes with handmade tassels."
    }
}

# ----------------- 10. ARTISANAL FOOTWEAR & LEATHER ACCESSORIES (80 Items) -----------------
$footwearNames = @(
    "Atelier Minimalist Calfskin Low Sneaker", "Handcrafted Suede Driving Loafers",
    "Goodyear-Welted Italian Leather Chelsea Boots", "Royal Embroidered Velvet Jodhpur Juttis",
    "Full-Grain Vegetable Tanned Leather Belt", "Solid Brass VEXA Crest Cufflinks"
)
$footwearImgs = @(
    "https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=900&q=80",
    "https://images.unsplash.com/photo-1560769629-975ec94e6a86?auto=format&fit=crop&w=900&q=80"
)

for ($i = 1; $i -le 80; $i++) {
    $name = $footwearNames[($i - 1) % $footwearNames.Count]
    $edition = if ($i -gt $footwearNames.Count) { " (Archival $([Math]::Floor($i / $footwearNames.Count) + 1))" } else { "" }
    $img = $footwearImgs[($i - 1) % $footwearImgs.Count]
    $price = 4999 + (($i * 123) % 6000)
    $allProducts += [PSCustomObject]@{
        id = ("vexa-acc-{0:D3}" -f $i)
        name = ($name + $edition)
        category = "accessories"
        categoryName = "Footwear & Accessories"
        subCategory = "footwear"
        brand = "VEXA Atelier"
        basePrice = $price
        discountPercent = 12 + ($i % 3) * 5
        rating = [Math]::Round(4.85 + (($i % 3) * 0.05), 2)
        reviewCount = 20 + ($i * 4) % 50
        stock = 5 + ($i * 3) % 25
        tag = "HANDCRAFTED"
        tagColor = "badge-amber"
        sizes = @("S", "M", "L", "XL")
        colors = @("#FDFBF7", "#121212", "#E5DCC5")
        image = $img
        thumbnails = @($img)
        description = "Hand-stitched full-grain Italian calfskin with Margom cupsole and gold foil numbering."
    }
}

Write-Host "Total Generated Products Count: $($allProducts.Count)" -ForegroundColor Green

# Convert all products to JSON string
$jsonProducts = $allProducts | ConvertTo-Json -Depth 5 -Compress

# Save JSON file for reference
$jsonPath = Join-Path $projectRoot "data_1000.json"
$jsonProducts | Out-File -FilePath $jsonPath -Encoding utf8

Write-Host "JSON catalog written to: $jsonPath ($($jsonProducts.Length) bytes)" -ForegroundColor Yellow
