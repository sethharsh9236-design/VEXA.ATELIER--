# =====================================================================
# VEXA | CLOTHING COLLECTIVE | JAIPUR
# Clean, Bug-Free Master Index Builder (1,100 Products + Full UI)
# =====================================================================

$ErrorActionPreference = "Stop"
$projectRoot = "C:\Users\sethh\.gemini\antigravity\scratch\vexa-ecommerce"
$jsonPath = Join-Path $projectRoot "data_1000.json"
$htmlPath = Join-Path $projectRoot "index.html"

if (-not (Test-Path $jsonPath)) {
    throw "data_1000.json not found at $jsonPath"
}

$jsonProducts = (Get-Content -Raw -Path $jsonPath -Encoding utf8).Trim()

$htmlHead = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>VEXA | CLOTHING COLLECTIVE | JAIPUR</title>
  <meta name="description" content="VEXA - Luxury clothing collective Jaipur. Architectural oversized tees, selvedge denim, Matka silk bandhgalas, luxury lingerie, innerwear & minimalist footwear." />
  <meta name="theme-color" content="#FAFAFA" />
  <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cpolygon points='50,92 12,24 24,14 50,68' fill='%23C5A059'/%3E%3Cpolygon points='50,92 88,24 76,14 50,68' fill='%23D8C18B'/%3E%3Cpolygon points='50,8 59,24 50,40 41,24' fill='%23C5A059'/%3E%3C/svg%3E" />

  <style>
    :root {
      --bg-base: #FAFAFA;
      --bg-surface: #FFFFFF;
      --bg-elevated: #F4F4F6;
      --border-subtle: #EAEAEA;
      --border-focus: #C5A059;

      --gold-primary: #C5A059;
      --gold-light: #EADBBA;
      --gold-dark: #8E6924;
      --gold-shimmer: linear-gradient(135deg, #FAF1DE 0%, #D8C18B 40%, #C5A059 70%, #8E6924 100%);

      --color-charcoal: #121212;
      --color-text-body: #2D3748;
      --color-text-muted: #718096;

      --tag-coral: #FF6B6B;
      --tag-coral-bg: #FFF0F0;
      --tag-mint: #10B981;
      --tag-mint-bg: #ECFDF5;
      --tag-lavender: #8B5CF6;
      --tag-lavender-bg: #F5F3FF;
      --tag-amber: #F59E0B;
      --tag-amber-bg: #FFFBEB;

      --shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.04);
      --shadow-md: 0 10px 25px -5px rgba(0, 0, 0, 0.06);
      --shadow-gold: 0 8px 30px rgba(197, 160, 89, 0.25);

      --radius-sm: 8px;
      --radius-md: 14px;
      --radius-lg: 20px;
      --radius-full: 9999px;

      --transition-fast: 0.2s cubic-bezier(0.16, 1, 0.3, 1);
      --transition-smooth: 0.4s cubic-bezier(0.16, 1, 0.3, 1);
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      -webkit-font-smoothing: antialiased;
    }

    body {
      background-color: var(--bg-base);
      color: var(--color-text-body);
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
      overflow-x: hidden;
      line-height: 1.5;
    }

    a { text-decoration: none; color: inherit; }
    button, input, select, textarea { font-family: inherit; outline: none; }

    /* ==================== 1. LIQUID SPLASH SCREEN ==================== */
    #splashScreen {
      position: fixed;
      inset: 0;
      z-index: 99999;
      background: #FFFFFF;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      transition: opacity 0.65s cubic-bezier(0.65, 0, 0.35, 1), visibility 0.65s;
    }

    #splashScreen.docking .splash-content {
      transform: translate(-38vw, -42vh) scale(0.32);
      opacity: 0;
    }

    #splashScreen.docked {
      opacity: 0;
      visibility: hidden;
      pointer-events: none;
    }

    #liquidWaveCanvas {
      position: absolute;
      inset: 0;
      width: 100%;
      height: 100%;
      z-index: 1;
    }

    .splash-content {
      position: relative;
      z-index: 2;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
      transform: translate(0, 0) scale(1);
      transition: transform 0.75s cubic-bezier(0.22, 1, 0.36, 1), opacity 0.6s ease;
    }

    .splash-monogram-box {
      width: 120px;
      height: 120px;
      filter: drop-shadow(0 15px 35px rgba(197, 160, 89, 0.45));
      animation: splashLogoPulse 1.8s ease-in-out infinite alternate;
    }

    @keyframes splashLogoPulse {
      0% { transform: scale(0.96); filter: drop-shadow(0 10px 20px rgba(197, 160, 89, 0.3)); }
      100% { transform: scale(1.06); filter: drop-shadow(0 20px 45px rgba(197, 160, 89, 0.6)); }
    }

    .splash-title {
      margin-top: 20px;
      font-size: 1.5rem;
      letter-spacing: 0.32em;
      font-weight: 300;
      color: var(--color-charcoal);
      text-transform: uppercase;
    }

    .splash-subtitle {
      margin-top: 6px;
      font-size: 0.72rem;
      letter-spacing: 0.36em;
      color: var(--gold-primary);
      text-transform: uppercase;
      font-weight: 700;
    }

    .splash-loader-bar {
      width: 180px;
      height: 3px;
      background: rgba(197, 160, 89, 0.2);
      border-radius: 99px;
      margin-top: 24px;
      overflow: hidden;
      position: relative;
    }

    .splash-loader-progress {
      position: absolute;
      top: 0;
      left: 0;
      height: 100%;
      width: 0%;
      background: var(--gold-shimmer);
      border-radius: 99px;
    }

    /* ==================== 2. TOP HEADER (ULTRA-CLEAN) ==================== */
    .vexa-announcement-bar {
      background: var(--color-charcoal);
      color: #FFFFFF;
      font-size: 0.72rem;
      letter-spacing: 0.12em;
      text-align: center;
      padding: 7px 16px;
      font-weight: 500;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-wrap: wrap;
      gap: 10px;
    }

    .vexa-announcement-bar span.accent {
      color: var(--gold-light);
      font-weight: 700;
    }

    .vexa-header {
      position: sticky;
      top: 0;
      z-index: 1000;
      background: rgba(255, 255, 255, 0.95);
      backdrop-filter: blur(14px);
      -webkit-backdrop-filter: blur(14px);
      border-bottom: 1px solid var(--border-subtle);
    }

    .header-container {
      max-width: 1400px;
      margin: 0 auto;
      padding: 10px 24px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 18px;
      flex-wrap: wrap;
    }

    .header-brand {
      display: flex;
      align-items: center;
      cursor: pointer;
      flex-shrink: 0;
    }

    .header-monogram-icon {
      width: 44px;
      height: 44px;
      transition: transform var(--transition-fast);
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .header-brand:hover .header-monogram-icon {
      transform: scale(1.08);
    }

    .header-search-wrapper {
      flex: 1;
      max-width: 580px;
      min-width: 240px;
      position: relative;
    }

    .header-search-box {
      width: 100%;
      display: flex;
      align-items: center;
      background: var(--bg-elevated);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-full);
      padding: 8px 16px;
      transition: all var(--transition-fast);
    }

    .header-search-box:focus-within {
      background: #FFFFFF;
      border-color: var(--gold-primary);
      box-shadow: 0 0 0 3px rgba(197, 160, 89, 0.15);
    }

    .header-search-box input {
      border: none;
      background: transparent;
      width: 100%;
      margin-left: 10px;
      font-size: 0.88rem;
      color: var(--color-charcoal);
    }

    .search-suggestions-dropdown {
      position: absolute;
      top: calc(100% + 8px);
      left: 0;
      right: 0;
      background: #FFFFFF;
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-md);
      box-shadow: var(--shadow-md);
      display: none;
      max-height: 380px;
      overflow-y: auto;
      z-index: 1001;
    }

    .search-suggestions-dropdown.open { display: block; }

    .suggestion-item {
      display: flex;
      align-items: center;
      gap: 14px;
      padding: 10px 16px;
      cursor: pointer;
      border-bottom: 1px solid #F5F5F5;
      transition: background var(--transition-fast);
    }

    .suggestion-item:hover { background: var(--bg-elevated); }

    .suggestion-thumb {
      width: 40px;
      height: 48px;
      object-fit: cover;
      border-radius: var(--radius-sm);
      background: #F1F1F3;
    }

    .header-actions {
      display: flex;
      align-items: center;
      gap: 6px;
      flex-shrink: 0;
    }

    .header-icon-btn {
      position: relative;
      background: transparent;
      border: none;
      width: 42px;
      height: 42px;
      border-radius: var(--radius-full);
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      color: var(--color-charcoal);
      transition: all var(--transition-fast);
    }

    .header-icon-btn:hover {
      background: var(--bg-elevated);
      color: var(--gold-primary);
    }

    .header-badge {
      position: absolute;
      top: 5px;
      right: 5px;
      background: var(--gold-primary);
      color: #FFFFFF;
      font-size: 0.64rem;
      font-weight: 700;
      min-width: 18px;
      height: 18px;
      border-radius: var(--radius-full);
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 0 4px;
      box-shadow: 0 2px 6px rgba(197, 160, 89, 0.4);
    }

    .admin-pill-btn {
      background: linear-gradient(135deg, #121212 0%, #2D3748 100%);
      color: var(--gold-light);
      border: 1px solid var(--gold-primary);
      padding: 6px 13px;
      border-radius: var(--radius-full);
      font-size: 0.72rem;
      font-weight: 700;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      cursor: pointer;
      display: flex;
      align-items: center;
      gap: 6px;
      transition: all var(--transition-fast);
      margin-left: 4px;
    }

    .admin-pill-btn:hover {
      box-shadow: var(--shadow-gold);
      transform: translateY(-1px);
    }

    @media (max-width: 768px) {
      .header-container { padding: 10px 14px; gap: 10px; }
      .header-search-wrapper { order: 3; min-width: 100%; max-width: 100%; }
      .admin-pill-btn span.admin-txt { display: none; }
    }

    /* ==================== 3. HERO CAROUSEL & CATEGORY PILLS ==================== */
    .hero-carousel-container {
      max-width: 1400px;
      margin: 18px auto 0;
      padding: 0 24px;
    }

    .hero-slide {
      position: relative;
      height: 430px;
      border-radius: var(--radius-lg);
      overflow: hidden;
      display: flex;
      align-items: center;
      padding: 0 56px;
      background: linear-gradient(135deg, #16161A 0%, #2D2A24 100%);
      color: #FFFFFF;
      box-shadow: var(--shadow-md);
    }

    .hero-bg-img {
      position: absolute;
      inset: 0;
      width: 100%;
      height: 100%;
      object-fit: cover;
      opacity: 0.72;
      transition: opacity 0.5s ease;
    }

    .hero-overlay {
      position: absolute;
      inset: 0;
      background: linear-gradient(90deg, rgba(18, 18, 18, 0.88) 0%, rgba(18, 18, 18, 0.42) 60%, transparent 100%);
    }

    .hero-content {
      position: relative;
      z-index: 2;
      max-width: 580px;
    }

    .hero-tag {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 6px 14px;
      background: rgba(197, 160, 89, 0.25);
      border: 1px solid var(--gold-primary);
      border-radius: var(--radius-full);
      color: var(--gold-light);
      font-size: 0.72rem;
      font-weight: 700;
      letter-spacing: 0.14em;
      text-transform: uppercase;
      margin-bottom: 14px;
      backdrop-filter: blur(8px);
    }

    .hero-heading {
      font-size: 2.5rem;
      font-weight: 800;
      line-height: 1.15;
      letter-spacing: -0.02em;
      margin-bottom: 12px;
    }

    .hero-subtext {
      font-size: 1rem;
      color: #E2E8F0;
      margin-bottom: 22px;
      font-weight: 400;
    }

    .hero-dots {
      position: absolute;
      bottom: 18px;
      right: 28px;
      z-index: 3;
      display: flex;
      gap: 8px;
    }

    .hero-dot {
      width: 26px;
      height: 5px;
      border-radius: 99px;
      background: rgba(255, 255, 255, 0.35);
      border: none;
      cursor: pointer;
      transition: all 0.3s;
    }

    .hero-dot.active {
      width: 44px;
      background: var(--gold-primary);
    }

    @media (max-width: 768px) {
      .hero-carousel-container { padding: 0 14px; }
      .hero-slide { height: 340px; padding: 0 22px; }
      .hero-heading { font-size: 1.65rem; }
      .hero-subtext { font-size: 0.88rem; }
    }

    .btn-gold {
      background: var(--gold-shimmer);
      color: #121212;
      font-weight: 700;
      font-size: 0.86rem;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      padding: 12px 26px;
      border-radius: var(--radius-full);
      border: none;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      box-shadow: 0 4px 18px rgba(197, 160, 89, 0.4);
      transition: all var(--transition-fast);
    }

    .btn-gold:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 25px rgba(197, 160, 89, 0.6);
    }

    /* Category Pills */
    .category-pills-bar {
      max-width: 1400px;
      margin: 22px auto 0;
      padding: 0 24px;
      display: flex;
      align-items: center;
      gap: 10px;
      overflow-x: auto;
      scrollbar-width: none;
    }
    .category-pills-bar::-webkit-scrollbar { display: none; }

    .category-pill {
      background: var(--bg-surface);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-full);
      padding: 8px 18px;
      font-size: 0.82rem;
      font-weight: 600;
      color: var(--color-charcoal);
      cursor: pointer;
      white-space: nowrap;
      transition: all var(--transition-fast);
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .category-pill:hover, .category-pill.active {
      background: var(--color-charcoal);
      color: #FFFFFF;
      border-color: var(--color-charcoal);
      box-shadow: var(--shadow-sm);
    }

    .category-pill.active span.pill-count {
      background: var(--gold-primary);
      color: #FFFFFF;
    }

    .pill-count {
      font-size: 0.68rem;
      background: var(--bg-elevated);
      color: var(--color-text-muted);
      padding: 2px 7px;
      border-radius: var(--radius-full);
    }

    /* ==================== 4. VIBRANT HIGHLIGHTS & DEAL TIMER ==================== */
    .highlights-strip {
      max-width: 1400px;
      margin: 24px auto 0;
      padding: 0 24px;
      display: grid;
      grid-template-columns: 1.5fr 1fr 1fr;
      gap: 16px;
    }

    @media (max-width: 992px) {
      .highlights-strip { grid-template-columns: 1fr; padding: 0 14px; }
    }

    .deal-card {
      background: linear-gradient(135deg, #FFFBEB 0%, #FEF3C7 100%);
      border: 1px solid #FDE68A;
      border-radius: var(--radius-md);
      padding: 16px 20px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 12px;
    }

    .deal-badge {
      background: var(--tag-amber);
      color: #FFFFFF;
      font-weight: 800;
      font-size: 0.72rem;
      letter-spacing: 0.1em;
      padding: 5px 10px;
      border-radius: var(--radius-sm);
      text-transform: uppercase;
      display: inline-block;
      margin-bottom: 6px;
    }

    .deal-text h3 { font-size: 1rem; font-weight: 800; color: #92400E; }
    .deal-text p { font-size: 0.78rem; color: #B45309; }

    .deal-timer { display: flex; align-items: center; gap: 6px; }

    .timer-unit {
      background: #FFFFFF;
      border: 1px solid #FDE68A;
      border-radius: var(--radius-sm);
      min-width: 42px;
      padding: 6px;
      text-align: center;
    }

    .timer-num { font-size: 1.1rem; font-weight: 800; color: #92400E; line-height: 1; }
    .timer-lbl { font-size: 0.56rem; text-transform: uppercase; font-weight: 700; color: #D97706; margin-top: 2px; }

    .promo-mini-card {
      border-radius: var(--radius-md);
      padding: 16px 20px;
      display: flex;
      flex-direction: column;
      justify-content: center;
      cursor: pointer;
      transition: transform var(--transition-fast);
    }

    .promo-mini-card:hover { transform: translateY(-2px); }

    /* ==================== 5. CATALOG & FACETED FILTERS ==================== */
    .catalog-section {
      max-width: 1400px;
      margin: 30px auto;
      padding: 0 24px;
    }

    @media (max-width: 768px) { .catalog-section { padding: 0 14px; } }

    .catalog-header-bar {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 18px;
      flex-wrap: wrap;
      gap: 12px;
    }

    .catalog-title-group h2 { font-size: 1.5rem; font-weight: 800; color: var(--color-charcoal); }
    .catalog-title-group p { font-size: 0.84rem; color: var(--color-text-muted); }

    .catalog-controls { display: flex; align-items: center; gap: 10px; flex-wrap: wrap; }

    .control-select {
      background: var(--bg-surface);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-full);
      padding: 8px 16px;
      font-size: 0.84rem;
      font-weight: 600;
      color: var(--color-charcoal);
      cursor: pointer;
    }

    .mobile-filter-toggle-btn {
      display: none;
      background: var(--color-charcoal);
      color: #FFFFFF;
      border: none;
      padding: 8px 16px;
      border-radius: var(--radius-full);
      font-size: 0.82rem;
      font-weight: 700;
      cursor: pointer;
    }

    .mobile-filter-close { display: none; }

    .catalog-layout {
      display: grid;
      grid-template-columns: 270px 1fr;
      gap: 26px;
      align-items: start;
    }

    @media (max-width: 992px) {
      .catalog-layout { grid-template-columns: 1fr; }
      .mobile-filter-toggle-btn { display: inline-flex; align-items: center; gap: 6px; }
      .filters-sidebar { display: none; }
      .filters-sidebar.mobile-open {
        display: block;
        position: fixed;
        inset: 0;
        z-index: 2000;
        background: #FFFFFF;
        padding: 24px;
        overflow-y: auto;
      }
      .filters-sidebar.mobile-open .mobile-filter-close {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 18px;
        padding-bottom: 12px;
        border-bottom: 1px solid var(--border-subtle);
      }
    }

    .filters-sidebar {
      background: var(--bg-surface);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-md);
      padding: 20px;
      box-shadow: var(--shadow-sm);
    }

    .filter-group {
      margin-bottom: 20px;
      padding-bottom: 16px;
      border-bottom: 1px solid #F0F0F0;
    }
    .filter-group:last-child { margin-bottom: 0; padding-bottom: 0; border-bottom: none; }

    .filter-title {
      font-size: 0.82rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.08em;
      color: var(--color-charcoal);
      margin-bottom: 10px;
    }

    .size-filter-grid { display: flex; flex-wrap: wrap; gap: 7px; }

    .size-btn {
      min-width: 40px;
      height: 36px;
      padding: 0 8px;
      border: 1px solid var(--border-subtle);
      background: var(--bg-surface);
      border-radius: var(--radius-sm);
      font-size: 0.76rem;
      font-weight: 700;
      cursor: pointer;
      transition: all var(--transition-fast);
    }

    .size-btn:hover, .size-btn.active {
      background: var(--color-charcoal);
      color: #FFFFFF;
      border-color: var(--color-charcoal);
    }

    .color-swatch-list { display: flex; flex-wrap: wrap; gap: 10px; }

    .color-swatch-btn {
      width: 28px;
      height: 28px;
      border-radius: var(--radius-full);
      border: 2px solid #FFFFFF;
      box-shadow: 0 0 0 1px #CBD5E1;
      cursor: pointer;
      transition: transform var(--transition-fast);
    }

    .color-swatch-btn.active {
      transform: scale(1.18);
      box-shadow: 0 0 0 2px var(--gold-primary);
    }

    .price-range-slider { width: 100%; accent-color: var(--gold-primary); }
    .price-labels { display: flex; justify-content: space-between; font-size: 0.78rem; color: var(--color-text-muted); margin-top: 6px; font-weight: 600; }

    .products-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(265px, 1fr));
      gap: 22px;
    }

    .product-card {
      background: var(--bg-surface);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-md);
      overflow: hidden;
      transition: all var(--transition-smooth);
      position: relative;
      display: flex;
      flex-direction: column;
    }

    .product-card:hover {
      transform: translateY(-5px);
      box-shadow: var(--shadow-md);
      border-color: #D8C18B;
    }

    .product-thumb-wrapper {
      position: relative;
      width: 100%;
      height: 320px;
      overflow: hidden;
      background: linear-gradient(135deg, #F4F4F6 0%, #FAF7EE 100%);
      cursor: pointer;
    }

    .product-thumb-img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: transform 0.6s cubic-bezier(0.16, 1, 0.3, 1);
    }

    .product-card:hover .product-thumb-img { transform: scale(1.06); }

    .card-badges-stack {
      position: absolute;
      top: 12px;
      left: 12px;
      display: flex;
      flex-direction: column;
      gap: 6px;
      z-index: 2;
    }

    .badge-pill {
      font-size: 0.66rem;
      font-weight: 800;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      padding: 4px 10px;
      border-radius: var(--radius-full);
      box-shadow: var(--shadow-sm);
    }

    .badge-coral { background: var(--tag-coral); color: #FFFFFF; }
    .badge-mint { background: var(--tag-mint); color: #FFFFFF; }
    .badge-lavender { background: var(--tag-lavender); color: #FFFFFF; }
    .badge-amber { background: var(--tag-amber); color: #FFFFFF; }

    .card-wishlist-btn {
      position: absolute;
      top: 12px;
      right: 12px;
      background: rgba(255, 255, 255, 0.92);
      border: none;
      width: 36px;
      height: 36px;
      border-radius: var(--radius-full);
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      color: var(--color-charcoal);
      transition: all var(--transition-fast);
      z-index: 2;
    }

    .card-wishlist-btn:hover, .card-wishlist-btn.wishlisted {
      background: #FFFFFF;
      color: #E11D48;
      transform: scale(1.1);
    }

    .product-details-body {
      padding: 15px;
      display: flex;
      flex-direction: column;
      flex: 1;
    }

    .product-brand-tag {
      font-size: 0.68rem;
      letter-spacing: 0.14em;
      text-transform: uppercase;
      color: var(--gold-primary);
      font-weight: 700;
    }

    .product-name {
      font-size: 0.96rem;
      font-weight: 700;
      color: var(--color-charcoal);
      margin: 4px 0 8px;
      line-height: 1.3;
      cursor: pointer;
    }

    .product-rating-row {
      display: flex;
      align-items: center;
      gap: 6px;
      margin-bottom: 10px;
      font-size: 0.78rem;
    }

    .rating-star-badge {
      background: var(--tag-amber-bg);
      color: #B45309;
      font-weight: 700;
      padding: 2px 7px;
      border-radius: var(--radius-sm);
    }

    .rating-count { color: var(--color-text-muted); }

    .product-price-row {
      display: flex;
      align-items: baseline;
      gap: 8px;
      margin-top: auto;
      margin-bottom: 12px;
    }

    .current-price { font-size: 1.2rem; font-weight: 800; color: var(--color-charcoal); }
    .original-price { font-size: 0.85rem; color: var(--color-text-muted); text-decoration: line-through; }
    .discount-percent { font-size: 0.76rem; font-weight: 700; color: #15803D; }

    .btn-add-cart {
      width: 100%;
      background: var(--color-charcoal);
      color: #FFFFFF;
      border: none;
      padding: 10px;
      border-radius: var(--radius-sm);
      font-size: 0.8rem;
      font-weight: 700;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      cursor: pointer;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      transition: all var(--transition-fast);
    }

    .btn-add-cart:hover { background: var(--gold-primary); color: #121212; }

    /* ==================== 6. CART DRAWER ==================== */
    .cart-drawer-overlay {
      position: fixed;
      inset: 0;
      background: rgba(0, 0, 0, 0.45);
      backdrop-filter: blur(4px);
      z-index: 9999;
      opacity: 0;
      visibility: hidden;
      transition: all var(--transition-smooth);
    }
    .cart-drawer-overlay.open { opacity: 1; visibility: visible; }

    .cart-drawer {
      position: fixed;
      top: 0;
      right: 0;
      bottom: 0;
      width: 100%;
      max-width: 440px;
      background: #FFFFFF;
      z-index: 10000;
      box-shadow: -10px 0 40px rgba(0, 0, 0, 0.15);
      display: flex;
      flex-direction: column;
      transform: translateX(100%);
      transition: transform var(--transition-smooth);
    }
    .cart-drawer-overlay.open .cart-drawer { transform: translateX(0); }

    .cart-header {
      padding: 18px 22px;
      border-bottom: 1px solid var(--border-subtle);
      display: flex;
      align-items: center;
      justify-content: space-between;
    }
    .cart-header h3 { font-size: 1.1rem; font-weight: 800; color: var(--color-charcoal); }
    .close-drawer-btn { background: transparent; border: none; font-size: 1.5rem; cursor: pointer; color: var(--color-charcoal); }

    .free-shipping-meter { padding: 12px 22px; background: var(--tag-mint-bg); border-bottom: 1px solid #D1FAE5; }
    .shipping-msg { font-size: 0.78rem; font-weight: 700; color: #065F46; margin-bottom: 6px; }
    .shipping-progress-bg { height: 6px; background: #A7F3D0; border-radius: 99px; overflow: hidden; }
    .shipping-progress-fill { height: 100%; background: var(--tag-mint); border-radius: 99px; transition: width var(--transition-smooth); }

    .cart-items-body { flex: 1; padding: 18px 22px; overflow-y: auto; display: flex; flex-direction: column; gap: 14px; }
    .cart-empty-state { margin: auto; text-align: center; color: var(--color-text-muted); }
    .cart-item-row { display: flex; gap: 14px; padding-bottom: 14px; border-bottom: 1px solid #F1F1F1; }
    .cart-item-img { width: 70px; height: 88px; object-fit: cover; border-radius: var(--radius-sm); background: #F3F3F5; }
    .cart-item-info { flex: 1; }
    .cart-item-title { font-size: 0.88rem; font-weight: 700; color: var(--color-charcoal); }
    .cart-item-variant { font-size: 0.74rem; color: var(--color-text-muted); margin: 2px 0 8px; }
    .cart-item-bottom { display: flex; align-items: center; justify-content: space-between; }

    .qty-controls { display: flex; align-items: center; border: 1px solid var(--border-subtle); border-radius: var(--radius-sm); overflow: hidden; }
    .qty-btn { background: var(--bg-surface); border: none; width: 28px; height: 28px; cursor: pointer; font-weight: 700; }
    .qty-val { font-size: 0.82rem; font-weight: 700; min-width: 28px; text-align: center; }
    .cart-item-price { font-size: 0.94rem; font-weight: 800; color: var(--color-charcoal); }

    .cart-footer { padding: 18px 22px; border-top: 1px solid var(--border-subtle); background: #FAFAFA; }
    .coupon-input-group { display: flex; gap: 8px; margin-bottom: 12px; }
    .coupon-input { flex: 1; padding: 9px 12px; border: 1px solid var(--border-subtle); border-radius: var(--radius-sm); font-size: 0.82rem; text-transform: uppercase; font-weight: 600; }
    .coupon-btn { background: var(--color-charcoal); color: #FFFFFF; border: none; padding: 0 16px; border-radius: var(--radius-sm); font-size: 0.78rem; font-weight: 700; cursor: pointer; }
    .cart-totals-row { display: flex; justify-content: space-between; font-size: 0.84rem; color: var(--color-text-muted); margin-bottom: 5px; }
    .cart-total-final { display: flex; justify-content: space-between; font-size: 1.12rem; font-weight: 800; color: var(--color-charcoal); margin: 10px 0 14px; padding-top: 8px; border-top: 1px dashed #CBD5E1; }

    .btn-checkout {
      width: 100%;
      background: var(--gold-shimmer);
      color: #121212;
      border: none;
      padding: 13px;
      border-radius: var(--radius-full);
      font-size: 0.88rem;
      font-weight: 800;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      cursor: pointer;
      box-shadow: 0 4px 15px rgba(197, 160, 89, 0.4);
      transition: all var(--transition-fast);
    }
    .btn-checkout:hover { box-shadow: 0 8px 25px rgba(197, 160, 89, 0.6); transform: translateY(-1px); }

    /* ==================== 7. PDP MODAL ==================== */
    .pdp-modal-overlay, .checkout-modal-overlay, .admin-modal-overlay {
      position: fixed;
      inset: 0;
      background: rgba(0, 0, 0, 0.6);
      backdrop-filter: blur(6px);
      z-index: 10005;
      display: none;
      align-items: center;
      justify-content: center;
      padding: 18px;
    }
    .pdp-modal-overlay.open, .checkout-modal-overlay.open, .admin-modal-overlay.open { display: flex; }

    .pdp-modal {
      background: #FFFFFF;
      max-width: 980px;
      width: 100%;
      max-height: 92vh;
      border-radius: var(--radius-lg);
      overflow-y: auto;
      position: relative;
      box-shadow: var(--shadow-md);
      display: grid;
      grid-template-columns: 1fr 1.1fr;
      gap: 28px;
      padding: 28px;
    }

    @media (max-width: 768px) {
      .pdp-modal { grid-template-columns: 1fr; padding: 18px; }
    }

    .close-pdp-btn {
      position: absolute;
      top: 14px;
      right: 14px;
      background: #F1F1F1;
      border: none;
      width: 36px;
      height: 36px;
      border-radius: var(--radius-full);
      cursor: pointer;
      font-size: 1.25rem;
      display: flex;
      align-items: center;
      justify-content: center;
      z-index: 10;
    }

    .pdp-gallery { display: flex; flex-direction: column; gap: 12px; }
    .pdp-zoom-container {
      width: 100%;
      height: 420px;
      border-radius: var(--radius-md);
      overflow: hidden;
      background: #F8F8F8;
      cursor: zoom-in;
      position: relative;
    }
    .pdp-main-img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.2s ease-out; }
    .pdp-thumbnails { display: flex; gap: 10px; flex-wrap: wrap; }
    .pdp-thumb { width: 60px; height: 74px; object-fit: cover; border-radius: var(--radius-sm); cursor: pointer; border: 2px solid transparent; }
    .pdp-thumb.active { border-color: var(--gold-primary); }

    .pdp-brand { font-size: 0.74rem; font-weight: 700; color: var(--gold-primary); letter-spacing: 0.14em; text-transform: uppercase; }
    .pdp-title { font-size: 1.5rem; font-weight: 800; color: var(--color-charcoal); margin: 4px 0 10px; }
    .pdp-price-row { display: flex; align-items: baseline; gap: 12px; margin-bottom: 14px; }
    .pdp-stock-alert {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      background: var(--tag-coral-bg);
      color: #DC2626;
      font-size: 0.76rem;
      font-weight: 700;
      padding: 4px 10px;
      border-radius: var(--radius-full);
      margin-bottom: 14px;
    }

    .pincode-checker-box { background: var(--bg-elevated); border: 1px solid var(--border-subtle); border-radius: var(--radius-md); padding: 14px; margin: 16px 0; }
    .pincode-header { font-size: 0.78rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.06em; color: var(--color-charcoal); margin-bottom: 8px; }
    .pincode-input-row { display: flex; gap: 8px; }
    .pincode-input { flex: 1; padding: 8px 12px; border: 1px solid #CBD5E1; border-radius: var(--radius-sm); font-size: 0.84rem; font-weight: 600; }
    .pincode-btn { background: var(--color-charcoal); color: #FFFFFF; border: none; padding: 0 16px; border-radius: var(--radius-sm); font-size: 0.78rem; font-weight: 700; cursor: pointer; }
    .pincode-result { margin-top: 8px; font-size: 0.78rem; font-weight: 600; }

    .bundle-box { border: 1px solid var(--gold-light); background: #FAF7EE; border-radius: var(--radius-md); padding: 14px; margin-top: 18px; }
    .bundle-title { font-size: 0.8rem; font-weight: 800; color: #8E6924; text-transform: uppercase; letter-spacing: 0.06em; margin-bottom: 6px; }

    /* ==================== 8. CHECKOUT, ORDERS & ADMIN ==================== */
    .checkout-modal {
      background: #FFFFFF;
      max-width: 720px;
      width: 100%;
      max-height: 92vh;
      overflow-y: auto;
      border-radius: var(--radius-lg);
      padding: 28px;
      box-shadow: var(--shadow-md);
      position: relative;
    }
    .checkout-steps-nav { display: flex; justify-content: space-between; margin-bottom: 22px; gap: 8px; flex-wrap: wrap; }
    .checkout-step-pill { font-size: 0.78rem; font-weight: 700; color: var(--color-text-muted); display: flex; align-items: center; gap: 6px; }
    .checkout-step-pill.active { color: var(--color-charcoal); }
    .step-badge { width: 22px; height: 22px; border-radius: var(--radius-full); background: #E2E8F0; color: var(--color-charcoal); display: flex; align-items: center; justify-content: center; font-size: 0.72rem; }
    .checkout-step-pill.active .step-badge { background: var(--gold-primary); color: #FFFFFF; }

    .form-group { margin-bottom: 12px; }
    .form-label { display: block; font-size: 0.74rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.06em; color: var(--color-charcoal); margin-bottom: 5px; }
    .form-control { width: 100%; padding: 10px 12px; border: 1px solid var(--border-subtle); border-radius: var(--radius-sm); font-size: 0.86rem; }
    .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
    @media (max-width: 600px) { .form-row { grid-template-columns: 1fr; } }

    .timeline-container { margin: 20px 0; padding: 18px; background: var(--bg-elevated); border-radius: var(--radius-md); }
    .timeline-steps { display: flex; justify-content: space-between; position: relative; gap: 8px; flex-wrap: wrap; }
    .timeline-step { display: flex; flex-direction: column; align-items: center; text-align: center; flex: 1; min-width: 75px; }
    .timeline-icon { width: 36px; height: 36px; border-radius: var(--radius-full); background: #E2E8F0; color: #64748B; display: flex; align-items: center; justify-content: center; font-size: 0.88rem; margin-bottom: 6px; border: 3px solid #FFFFFF; }
    .timeline-step.completed .timeline-icon { background: var(--tag-mint); color: #FFFFFF; }
    .timeline-step.active .timeline-icon { background: var(--gold-primary); color: #FFFFFF; box-shadow: 0 0 0 4px rgba(197, 160, 89, 0.25); }
    .timeline-step-label { font-size: 0.72rem; font-weight: 700; color: var(--color-charcoal); }
    .timeline-step-date { font-size: 0.64rem; color: var(--color-text-muted); }

    .admin-panel {
      background: #FFFFFF;
      max-width: 1120px;
      width: 100%;
      max-height: 90vh;
      border-radius: var(--radius-lg);
      overflow-y: auto;
      padding: 28px;
      position: relative;
    }

    .admin-metrics-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 14px; margin: 18px 0 24px; }
    .metric-card { padding: 18px; border-radius: var(--radius-md); border: 1px solid var(--border-subtle); background: var(--bg-surface); }
    .metric-label { font-size: 0.72rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.08em; color: var(--color-text-muted); }
    .metric-val { font-size: 1.65rem; font-weight: 800; color: var(--color-charcoal); margin-top: 4px; }

    .admin-table { width: 100%; border-collapse: collapse; font-size: 0.82rem; }
    .admin-table th { text-align: left; padding: 10px 12px; background: var(--bg-elevated); font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.06em; color: var(--color-charcoal); }
    .admin-table td { padding: 10px 12px; border-bottom: 1px solid var(--border-subtle); }

    .vexa-toast {
      position: fixed;
      bottom: 24px;
      right: 24px;
      background: var(--color-charcoal);
      color: #FFFFFF;
      padding: 12px 20px;
      border-radius: var(--radius-full);
      font-size: 0.84rem;
      font-weight: 600;
      box-shadow: var(--shadow-md);
      z-index: 999999;
      transform: translateY(100px);
      opacity: 0;
      transition: all var(--transition-smooth);
      pointer-events: none;
    }
    .vexa-toast.show { transform: translateY(0); opacity: 1; }

    .vexa-footer { background: #121212; color: #F8FAFC; padding: 50px 24px 28px; margin-top: 56px; border-top: 1px solid #27272A; }
    .footer-inner { max-width: 1400px; margin: 0 auto; display: grid; grid-template-columns: 2fr 1fr 1fr 1fr; gap: 34px; padding-bottom: 34px; border-bottom: 1px solid #27272A; }
    @media (max-width: 768px) { .footer-inner { grid-template-columns: 1fr; } }
  </style>
</head>
<body>

  <!-- ==================== 1. LIQUID OPENING SPLASH SCREEN ==================== -->
  <div id="splashScreen">
    <canvas id="liquidWaveCanvas"></canvas>
    <div class="splash-content" id="splashContent">
      <div class="splash-monogram-box">
        <svg viewBox="0 0 100 100" width="100%" height="100%" xmlns="http://www.w3.org/2000/svg">
          <defs>
            <linearGradient id="splashGold" x1="0%" y1="0%" x2="100%" y2="100%">
              <stop offset="0%" stop-color="#EADBBA" />
              <stop offset="30%" stop-color="#D8C18B" />
              <stop offset="60%" stop-color="#C5A059" />
              <stop offset="100%" stop-color="#8E6924" />
            </linearGradient>
            <linearGradient id="splashShine" x1="0%" y1="100%" x2="100%" y2="0%">
              <stop offset="0%" stop-color="#8E6924" />
              <stop offset="50%" stop-color="#FAF1DE" />
              <stop offset="100%" stop-color="#C5A059" />
            </linearGradient>
          </defs>
          <g>
            <polygon points="50,92 12,24 24,14 50,68" fill="url(#splashGold)" />
            <polygon points="50,92 88,24 76,14 50,68" fill="url(#splashShine)" />
            <polygon points="50,68 24,14 36,14 50,46" fill="url(#splashShine)" opacity="0.95" />
            <polygon points="50,68 76,14 64,14 50,46" fill="url(#splashGold)" opacity="0.9" />
            <polygon points="50,8 59,24 50,40 41,24" fill="url(#splashGold)" stroke="#FAF1DE" stroke-width="0.8" />
            <line x1="28" y1="36" x2="72" y2="36" stroke="url(#splashShine)" stroke-width="1.8" stroke-linecap="round" />
          </g>
        </svg>
      </div>
      <h1 class="splash-title">V E X A</h1>
      <p class="splash-subtitle">CLOTHING COLLECTIVE • JAIPUR</p>
      <div class="splash-loader-bar">
        <div class="splash-loader-progress" id="splashProgressBar"></div>
      </div>
      <button onclick="VEXA_APP.finishSplashNow()" style="margin-top: 18px; background: transparent; border: 1px solid rgba(197,160,89,0.5); color: #8E6924; padding: 5px 14px; border-radius: 99px; font-size: 0.68rem; font-weight: 700; letter-spacing: 0.14em; text-transform: uppercase; cursor: pointer;">
        Enter Atelier →
      </button>
    </div>
  </div>

  <!-- ==================== 2. ANNOUNCEMENT TOP BAR ==================== -->
  <aside class="vexa-announcement-bar">
    <span>SPRING / SUMMER '26 COUTURE DROP IS LIVE</span>
    <span>•</span>
    <span>COMPLIMENTARY JAIPUR EXPRESS DELIVERY OVER ₹1,999</span>
    <span>•</span>
    <span>USE <span class="accent">VEXA10</span> (10% OFF) OR <span class="accent">INNERWEAR20</span> (20% OFF LINGERIE)</span>
  </aside>

  <!-- ==================== 3. ULTRA-CLEAN TOP HEADER ==================== -->
  <header class="vexa-header">
    <div class="header-container">
      <!-- Left: ONLY Geometric Golden Monogram Icon -->
      <div class="header-brand" onclick="VEXA_APP.resetFilters(); window.scrollTo({top: 0, behavior: 'smooth'})" title="VEXA | CLOTHING COLLECTIVE | JAIPUR">
        <div class="header-monogram-icon" id="headerDockTarget">
          <svg viewBox="0 0 100 100" width="100%" height="100%" xmlns="http://www.w3.org/2000/svg">
            <defs>
              <linearGradient id="headerGold" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" stop-color="#EADBBA" />
                <stop offset="40%" stop-color="#C5A059" />
                <stop offset="100%" stop-color="#8E6924" />
              </linearGradient>
            </defs>
            <g>
              <polygon points="50,92 12,24 24,14 50,68" fill="url(#headerGold)" />
              <polygon points="50,92 88,24 76,14 50,68" fill="url(#headerGold)" opacity="0.9" />
              <polygon points="50,68 24,14 36,14 50,46" fill="#FAF1DE" opacity="0.9" />
              <polygon points="50,68 76,14 64,14 50,46" fill="url(#headerGold)" />
              <polygon points="50,8 59,24 50,40 41,24" fill="url(#headerGold)" stroke="#FAF1DE" stroke-width="0.8" />
              <line x1="28" y1="36" x2="72" y2="36" stroke="#FAF1DE" stroke-width="1.8" stroke-linecap="round" />
            </g>
          </svg>
        </div>
      </div>

      <!-- Center: Smart Search Bar with Auto-Suggestions -->
      <div class="header-search-wrapper">
        <div class="header-search-box">
          <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#718096" stroke-width="2">
            <circle cx="11" cy="11" r="8"></circle>
            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
          </svg>
          <input type="text" id="searchInput" placeholder="Search Bras, Panties, Oversized Tees, Jeans, Bandhgalas..." autocomplete="off" />
        </div>
        <div class="search-suggestions-dropdown" id="searchSuggestions"></div>
      </div>

      <!-- Right: Minimal Icons -->
      <div class="header-actions">
        <button class="header-icon-btn" onclick="VEXA_APP.openWishlistView()" title="Saved Wishlist">
          <svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
            <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
          </svg>
          <span class="header-badge" id="wishlistBadge">0</span>
        </button>

        <button class="header-icon-btn" onclick="VEXA_APP.toggleCart(true)" title="Shopping Bag">
          <svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
            <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"></path>
            <line x1="3" y1="6" x2="21" y2="6"></line>
            <path d="M16 10a4 4 0 0 1-8 0"></path>
          </svg>
          <span class="header-badge" id="cartBadge">0</span>
        </button>

        <button class="header-icon-btn" onclick="VEXA_APP.openOrdersModal()" title="My Orders & Tracking">
          <svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
            <circle cx="12" cy="7" r="4"></circle>
          </svg>
        </button>

        <button class="admin-pill-btn" onclick="VEXA_APP.openAdminModal()" title="Admin Control Room">
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
            <rect x="3" y="3" width="7" height="7"></rect>
            <rect x="14" y="3" width="7" height="7"></rect>
            <rect x="14" y="14" width="7" height="7"></rect>
            <rect x="3" y="14" width="7" height="7"></rect>
          </svg>
          <span class="admin-txt">ADMIN</span>
        </button>
      </div>
    </div>
  </header>

  <!-- ==================== 4. AUTO-SLIDING HERO CAROUSEL ==================== -->
  <section class="hero-carousel-container">
    <div class="hero-slide" id="heroSlide">
      <img src="https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=1600&q=80" alt="VEXA Atelier" class="hero-bg-img" id="heroBgImg" />
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <span class="hero-tag" id="heroTag">✨ NEW SEASON ATELIER DROP</span>
        <h1 class="hero-heading" id="heroHeading">Architectural Heavyweight Silhouettes</h1>
        <p class="hero-subtext" id="heroSubtext">1,100+ luxury clothing & innerwear pieces crafted in Jaipur. Use code VEXA10 for instant privilege.</p>
        <button class="btn-gold" id="heroCtaBtn" onclick="VEXA_APP.scrollToCatalog()">
          SHOP COLLECTION →
        </button>
      </div>
      <div class="hero-dots" id="heroDots">
        <button class="hero-dot active" onclick="VEXA_APP.setHeroSlide(0)"></button>
        <button class="hero-dot" onclick="VEXA_APP.setHeroSlide(1)"></button>
        <button class="hero-dot" onclick="VEXA_APP.setHeroSlide(2)"></button>
      </div>
    </div>
  </section>

  <!-- ==================== 5. QUICK CATEGORY PILLS ==================== -->
  <nav class="category-pills-bar" id="categoryPills">
    <button class="category-pill active" onclick="VEXA_APP.filterCategory('all', this)">
      All Collections <span class="pill-count" id="pillAllCount">1,100</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('lingerie', this)" style="border-color: #E11D48; color: #E11D48;">
      ✨ Women's Lingerie & Bras/Panties <span class="pill-count" style="background: #FFF1F2; color: #E11D48;">180</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('mens-innerwear', this)">
      Men's Luxury Innerwear <span class="pill-count">120</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('oversized-tees', this)">
      Oversized Tees <span class="pill-count">150</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('straight-fit-jeans', this)">
      Straight-Fit Selvedge Jeans <span class="pill-count">120</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('hoodies', this)">
      Luxury Hoodies <span class="pill-count">100</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('bandhgalas', this)">
      Royal Bandhgalas <span class="pill-count">120</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('linen-shirts', this)">
      Linen Shirts <span class="pill-count">110</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('womens-couture', this)">
      Women's Couture & Ethnic <span class="pill-count">120</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('accessories', this)">
      Footwear & Accessories <span class="pill-count">80</span>
    </button>
  </nav>

  <!-- Lingerie Subcategory Pills -->
  <div id="lingerieSubPills" style="max-width: 1400px; margin: 12px auto 0; padding: 0 24px; display: none; align-items: center; gap: 8px; flex-wrap: wrap;">
    <span style="font-size: 0.74rem; font-weight: 700; color: #E11D48; text-transform: uppercase; letter-spacing: 0.08em;">Intimates & Innerwear:</span>
    <button class="category-pill active" onclick="VEXA_APP.filterSubCategory('all', this)" style="padding: 5px 14px; font-size: 0.75rem;">All Lingerie (180)</button>
    <button class="category-pill" onclick="VEXA_APP.filterSubCategory('bras', this)" style="padding: 5px 14px; font-size: 0.75rem;">👙 Bras (80)</button>
    <button class="category-pill" onclick="VEXA_APP.filterSubCategory('panties', this)" style="padding: 5px 14px; font-size: 0.75rem;">🩲 Panties & Briefs (75)</button>
    <button class="category-pill" onclick="VEXA_APP.filterSubCategory('sleepwear', this)" style="padding: 5px 14px; font-size: 0.75rem;">🌙 Babydoll & Robe Sets (25)</button>
  </div>

  <!-- ==================== 6. DEAL OF THE DAY & VIBRANT CARDS ==================== -->
  <section class="highlights-strip">
    <div class="deal-card">
      <div class="deal-text">
        <span class="deal-badge">⚡ DEAL OF THE DAY</span>
        <h3>Jaipur Royal Festive Sale — Extra 25% OFF</h3>
        <p>Use code <strong>FESTIVE25</strong> or <strong>INNERWEAR20</strong> at checkout</p>
      </div>
      <div class="deal-timer">
        <div class="timer-unit"><div class="timer-num" id="timerHours">07</div><div class="timer-lbl">Hrs</div></div>
        <div class="timer-unit"><div class="timer-num" id="timerMinutes">42</div><div class="timer-lbl">Min</div></div>
        <div class="timer-unit"><div class="timer-num" id="timerSeconds">19</div><div class="timer-lbl">Sec</div></div>
      </div>
    </div>

    <div class="promo-mini-card" onclick="VEXA_APP.filterCategory('lingerie')" style="background: linear-gradient(135deg, #FFF0F0 0%, #FFE4E6 100%); border: 1px solid #FECDD3;">
      <span style="font-size: 0.68rem; font-weight: 800; color: #FF6B6B; letter-spacing: 0.1em; text-transform: uppercase;">🔥 TRENDING IN JAIPUR</span>
      <h4 style="font-size: 0.98rem; font-weight: 800; color: #881337; margin: 4px 0;">VEXA Intimates & Lingerie</h4>
      <p style="font-size: 0.76rem; color: #9F1239;">Seamless Bras, Chantilly Lace & Silk Panties →</p>
    </div>

    <div class="promo-mini-card" onclick="VEXA_APP.filterCategory('oversized-tees')" style="background: linear-gradient(135deg, #F5F3FF 0%, #EDE9FE 100%); border: 1px solid #DDD6FE;">
      <span style="font-size: 0.68rem; font-weight: 800; color: #8B5CF6; letter-spacing: 0.1em; text-transform: uppercase;">✨ RECOMMENDED FOR YOU</span>
      <h4 style="font-size: 0.98rem; font-weight: 800; color: #4C1D95; margin: 4px 0;">300 GSM Giza Streetwear</h4>
      <p style="font-size: 0.76rem; color: #5B21B6;">Free Express Delivery over ₹1,999 →</p>
    </div>
  </section>

  <!-- ==================== 7. CATALOG & FILTERS ==================== -->
  <main class="catalog-section" id="catalogSection">
    <div id="wishlistBanner" style="display: none; background: #FFF1F2; border: 1px solid #FECDD3; padding: 12px 18px; border-radius: var(--radius-md); margin-bottom: 18px; align-items: center; justify-content: space-between; gap: 12px; flex-wrap: wrap;">
      <span style="font-size: 0.88rem; font-weight: 700; color: #9F1239;">❤️ Viewing Your Saved Wishlist Pieces</span>
      <button onclick="VEXA_APP.resetFilters()" style="background: #9F1239; color: #FFF; border: none; padding: 6px 14px; border-radius: 99px; font-size: 0.75rem; font-weight: 700; cursor: pointer;">Show All 1,100 Products</button>
    </div>

    <div class="catalog-header-bar">
      <div class="catalog-title-group">
        <h2>Curated Jaipur Collection</h2>
        <p>Showing <span id="displayedProductsCount">1,100</span> verified luxury pieces with live stock</p>
      </div>
      <div class="catalog-controls">
        <button class="mobile-filter-toggle-btn" onclick="document.getElementById('filtersSidebar').classList.add('mobile-open')">
          ⚙ Filters
        </button>
        <select class="control-select" id="sortBySelect" onchange="VEXA_APP.handleSortChange(this.value)">
          <option value="recommended">Featured / Recommended</option>
          <option value="price-asc">Price: Low to High</option>
          <option value="price-desc">Price: High to Low</option>
          <option value="newest">Newest Drops First</option>
          <option value="rating">Highest Rated (4.8★+)</option>
        </select>
      </div>
    </div>

    <div class="catalog-layout">
      <!-- Filters Sidebar -->
      <aside class="filters-sidebar" id="filtersSidebar">
        <div class="mobile-filter-close">
          <strong style="font-size: 1rem;">Filter Collection</strong>
          <button onclick="document.getElementById('filtersSidebar').classList.remove('mobile-open')" style="background: #F1F1F3; border: none; padding: 6px 12px; border-radius: 99px; font-weight: 700; cursor: pointer;">Done ✓</button>
        </div>

        <div class="filter-group">
          <div class="filter-title">Apparel & Innerwear Size</div>
          <div class="size-filter-grid">
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('XS', this)">XS</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('S', this)">S</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('M', this)">M</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('L', this)">L</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('XL', this)">XL</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('XXL', this)">XXL</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('32B', this)">32B</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('34B', this)">34B</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('36C', this)">36C</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('30', this)">30</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('32', this)">32</button>
            <button class="size-btn" onclick="VEXA_APP.toggleSizeFilter('34', this)">34</button>
          </div>
        </div>

        <div class="filter-group">
          <div class="filter-title">Color Palette</div>
          <div class="color-swatch-list">
            <button class="color-swatch-btn" style="background: #C5A059;" title="Champagne Gold" onclick="VEXA_APP.toggleColorFilter('#C5A059', this)"></button>
            <button class="color-swatch-btn" style="background: #121212;" title="Onyx Black" onclick="VEXA_APP.toggleColorFilter('#121212', this)"></button>
            <button class="color-swatch-btn" style="background: #1E293B;" title="Selvedge Indigo" onclick="VEXA_APP.toggleColorFilter('#1E293B', this)"></button>
            <button class="color-swatch-btn" style="background: #FDFBF7;" title="Heritage Ivory" onclick="VEXA_APP.toggleColorFilter('#FDFBF7', this)"></button>
            <button class="color-swatch-btn" style="background: #E5DCC5;" title="Jaipur Sand" onclick="VEXA_APP.toggleColorFilter('#E5DCC5', this)"></button>
            <button class="color-swatch-btn" style="background: #E11D48;" title="Crimson Rose" onclick="VEXA_APP.toggleColorFilter('#E11D48', this)"></button>
            <button class="color-swatch-btn" style="background: #D97706;" title="Jaipur Ochre" onclick="VEXA_APP.toggleColorFilter('#D97706', this)"></button>
          </div>
        </div>

        <div class="filter-group">
          <div class="filter-title">Max Price</div>
          <input type="range" class="price-range-slider" min="500" max="25000" step="500" value="25000" id="priceSlider" oninput="VEXA_APP.handlePriceSlider(this.value)" />
          <div class="price-labels">
            <span>₹500</span>
            <span id="priceSliderLabel" style="color: var(--color-charcoal); font-weight: 700;">Up to ₹25,000</span>
          </div>
        </div>

        <div class="filter-group">
          <div class="filter-title">Minimum Discount</div>
          <select class="form-control" id="discountFilterSelect" onchange="VEXA_APP.handleDiscountFilter(this.value)" style="padding: 7px 10px; font-size: 0.8rem;">
            <option value="0">All Discounts</option>
            <option value="15">15% Off & Above</option>
            <option value="20">20% Off & Above</option>
            <option value="25">25% Off & Above</option>
          </select>
        </div>

        <div class="filter-group">
          <div class="filter-title">Customer Rating</div>
          <label style="display: flex; align-items: center; gap: 8px; font-size: 0.82rem; cursor: pointer;">
            <input type="checkbox" id="ratingCheck" onchange="VEXA_APP.toggleRatingCheck(this.checked)" />
            <span>4.5★ & Above Only</span>
          </label>
        </div>

        <button onclick="VEXA_APP.resetFilters()" style="width: 100%; background: #F1F1F3; border: 1px solid var(--border-subtle); padding: 9px; border-radius: var(--radius-sm); font-size: 0.78rem; font-weight: 700; cursor: pointer;">
          RESET ALL FILTERS
        </button>
      </aside>

      <!-- Products Grid -->
      <section class="products-grid" id="productsGrid"></section>
    </div>

    <!-- Pagination -->
    <div style="margin-top: 38px; display: flex; flex-direction: column; align-items: center; gap: 14px;">
      <div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap; justify-content: center;" id="paginationControls"></div>
      <button onclick="VEXA_APP.loadMoreItems()" id="loadMoreBtn" style="background: var(--bg-surface); border: 2px solid var(--gold-primary); color: var(--color-charcoal); font-weight: 800; font-size: 0.84rem; letter-spacing: 0.08em; text-transform: uppercase; padding: 11px 30px; border-radius: var(--radius-full); cursor: pointer;">
        LOAD MORE (+24 LUXURY PIECES)
      </button>
      <div style="font-size: 0.78rem; color: var(--color-text-muted);" id="paginationSummary">Showing 1 - 24 of 1,100 pieces</div>
    </div>
  </main>

  <!-- ==================== SIZE GUIDE MODAL ==================== -->
  <div class="pdp-modal-overlay" id="sizeGuideModalOverlay" onclick="if(event.target === this) document.getElementById('sizeGuideModalOverlay').classList.remove('open')">
    <div class="pdp-modal" style="grid-template-columns: 1fr; max-width: 720px;">
      <button class="close-pdp-btn" onclick="document.getElementById('sizeGuideModalOverlay').classList.remove('open')">&times;</button>
      <div>
        <h2 style="font-size: 1.35rem; font-weight: 800; color: var(--color-charcoal); margin-bottom: 4px;">VEXA Master Size & Measurement Guide</h2>
        <p style="font-size: 0.8rem; color: var(--gold-primary); font-weight: 700; margin-bottom: 18px;">Precision Fit for Luxury Apparel, Bras, Panties & Innerwear</p>

        <h3 style="font-size: 0.92rem; font-weight: 800; color: #E11D48; margin: 14px 0 8px;">👙 Women's Bra Sizing Chart (Inches)</h3>
        <div style="overflow-x: auto;">
          <table class="admin-table" style="font-size: 0.78rem; margin-bottom: 16px;">
            <thead><tr><th>Band Size</th><th>Underbust</th><th>Cup A</th><th>Cup B</th><th>Cup C</th><th>Cup D</th></tr></thead>
            <tbody>
              <tr><td><strong>32</strong></td><td>27" - 29"</td><td>33"</td><td>34"</td><td>35"</td><td>36"</td></tr>
              <tr><td><strong>34</strong></td><td>29" - 31"</td><td>35"</td><td>36"</td><td>37"</td><td>38"</td></tr>
              <tr><td><strong>36</strong></td><td>31" - 33"</td><td>37"</td><td>38"</td><td>39"</td><td>40"</td></tr>
              <tr><td><strong>38</strong></td><td>33" - 35"</td><td>39"</td><td>40"</td><td>41"</td><td>42"</td></tr>
            </tbody>
          </table>
        </div>

        <h3 style="font-size: 0.92rem; font-weight: 800; color: #E11D48; margin: 14px 0 8px;">🩲 Women's & Men's Panty / Brief Sizing</h3>
        <div style="overflow-x: auto;">
          <table class="admin-table" style="font-size: 0.78rem; margin-bottom: 16px;">
            <thead><tr><th>Size</th><th>Waist</th><th>Hip Measurement</th><th>Fit Profile</th></tr></thead>
            <tbody>
              <tr><td><strong>XS</strong></td><td>24" - 26"</td><td>34" - 36"</td><td>Petite Snug</td></tr>
              <tr><td><strong>S</strong></td><td>26" - 28"</td><td>36" - 38"</td><td>Slim Sculpt</td></tr>
              <tr><td><strong>M</strong></td><td>28" - 30"</td><td>38" - 40"</td><td>Standard Regular</td></tr>
              <tr><td><strong>L</strong></td><td>30" - 33"</td><td>40" - 43"</td><td>Comfort Relaxed</td></tr>
              <tr><td><strong>XL / XXL</strong></td><td>34" - 38"</td><td>43" - 47"</td><td>Generous Coverage</td></tr>
            </tbody>
          </table>
        </div>

        <h3 style="font-size: 0.92rem; font-weight: 800; color: var(--color-charcoal); margin: 14px 0 8px;">👕 Apparel, Tees & Bandhgalas (Inches)</h3>
        <div style="overflow-x: auto;">
          <table class="admin-table" style="font-size: 0.78rem;">
            <thead><tr><th>Size</th><th>Chest</th><th>Length</th><th>Shoulder</th></tr></thead>
            <tbody>
              <tr><td><strong>S (38)</strong></td><td>38"</td><td>28.5"</td><td>18.0"</td></tr>
              <tr><td><strong>M (40)</strong></td><td>40"</td><td>29.5"</td><td>19.0"</td></tr>
              <tr><td><strong>L (42)</strong></td><td>42"</td><td>30.5"</td><td>20.0"</td></tr>
              <tr><td><strong>XL (44)</strong></td><td>44"</td><td>31.5"</td><td>21.0"</td></tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>

  <!-- ==================== 8. SLIDE-OVER MINI-CART DRAWER ==================== -->
  <div class="cart-drawer-overlay" id="cartDrawerOverlay" onclick="if(event.target === this) VEXA_APP.toggleCart(false)">
    <div class="cart-drawer">
      <div class="cart-header">
        <h3>Shopping Bag (<span id="cartDrawerCount">0</span>)</h3>
        <button class="close-drawer-btn" onclick="VEXA_APP.toggleCart(false)">&times;</button>
      </div>

      <div class="free-shipping-meter">
        <div class="shipping-msg" id="freeShippingMsg">Add ₹1,999 for Complimentary Jaipur Express Shipping</div>
        <div class="shipping-progress-bg"><div class="shipping-progress-fill" id="shippingProgressFill" style="width: 0%;"></div></div>
      </div>

      <div class="cart-items-body" id="cartItemsList"></div>

      <div class="cart-footer">
        <div class="coupon-input-group">
          <input type="text" class="coupon-input" id="couponInput" placeholder="Promo: VEXA10 or INNERWEAR20" onkeydown="if(event.key==='Enter') VEXA_APP.applyCoupon()" />
          <button class="coupon-btn" onclick="VEXA_APP.applyCoupon()">APPLY</button>
        </div>
        <div class="cart-totals-row"><span>Subtotal</span><span id="cartSubtotalText">₹0</span></div>
        <div class="cart-totals-row" id="couponDiscountRow" style="display: none; color: #15803D;"><span>Coupon Privilege</span><span id="couponDiscountText">-₹0</span></div>
        <div class="cart-totals-row"><span>Estimated Shipping</span><span id="cartShippingText">₹150</span></div>
        <div class="cart-total-final"><span>Total Amount</span><span id="cartTotalText">₹0</span></div>
        <button class="btn-checkout" onclick="VEXA_APP.openCheckoutModal()">PROCEED TO SECURE CHECKOUT</button>
      </div>
    </div>
  </div>

  <!-- ==================== 9. PRODUCT DETAIL MODAL (PDP) ==================== -->
  <div class="pdp-modal-overlay" id="pdpModalOverlay" onclick="if(event.target === this) VEXA_APP.closePdpModal()">
    <div class="pdp-modal">
      <button class="close-pdp-btn" onclick="VEXA_APP.closePdpModal()">&times;</button>

      <div class="pdp-gallery">
        <div class="pdp-zoom-container" onmousemove="VEXA_APP.handlePdpZoom(event, this)" onmouseleave="VEXA_APP.resetPdpZoom()">
          <img src="" alt="Product" class="pdp-main-img" id="pdpMainImg" />
        </div>
        <div class="pdp-thumbnails" id="pdpThumbnails"></div>
      </div>

      <div class="pdp-details">
        <span class="pdp-brand" id="pdpBrand">VEXA ATELIER • JAIPUR</span>
        <h2 class="pdp-title" id="pdpTitle">Product Title</h2>

        <div class="pdp-price-row">
          <span class="current-price" id="pdpPrice" style="font-size: 1.45rem;">₹0</span>
          <span class="original-price" id="pdpOriginalPrice">₹0</span>
          <span class="discount-percent" id="pdpDiscount">0% OFF</span>
        </div>

        <div class="pdp-stock-alert" id="pdpStockAlert">⚡ Only 3 pieces left in Jaipur stock</div>

        <p id="pdpDescription" style="font-size: 0.86rem; color: var(--color-text-body); margin-bottom: 14px; line-height: 1.6;"></p>

        <!-- Color Switcher -->
        <div style="margin-bottom: 14px;">
          <div style="font-size: 0.74rem; font-weight: 700; text-transform: uppercase; margin-bottom: 6px;">Select Color</div>
          <div class="color-swatch-list" id="pdpColorSwatches"></div>
        </div>

        <!-- Size Selector -->
        <div style="margin-bottom: 14px;">
          <div style="display: flex; justify-content: space-between; font-size: 0.74rem; font-weight: 700; text-transform: uppercase; margin-bottom: 6px;">
            <span>Select Size</span>
            <span style="color: var(--gold-primary); cursor: pointer;" onclick="VEXA_APP.openSizeGuideModal()">Size Guide 📏</span>
          </div>
          <div class="size-filter-grid" id="pdpSizeButtons"></div>
        </div>

        <!-- Pincode Checker -->
        <div class="pincode-checker-box">
          <div class="pincode-header">Check Delivery Date & COD Availability</div>
          <div class="pincode-input-row">
            <input type="text" class="pincode-input" id="pdpPincodeInput" placeholder="Enter 6-digit Pincode (e.g. 302001)" maxlength="6" onkeydown="if(event.key==='Enter') VEXA_APP.checkPincode()" />
            <button class="pincode-btn" onclick="VEXA_APP.checkPincode()">CHECK</button>
          </div>
          <div class="pincode-result" id="pdpPincodeResult"></div>
        </div>

        <button class="btn-checkout" id="pdpAddToCartBtn" onclick="VEXA_APP.addCurrentPdpToCart()" style="margin-top: 8px;">ADD TO SHOPPING BAG</button>

        <div class="bundle-box">
          <div class="bundle-title">👑 FREQUENTLY BOUGHT TOGETHER</div>
          <p style="font-size: 0.78rem; color: #4B5563; margin-bottom: 8px;">Pair with a matching Jaipur essential piece to unlock complimentary express shipping.</p>
          <button onclick="VEXA_APP.addBundleToCart()" style="background: #121212; color: #FFFFFF; border: none; padding: 7px 14px; border-radius: var(--radius-sm); font-size: 0.74rem; font-weight: 700; cursor: pointer;">+ ADD COMPLETE BUNDLE</button>
        </div>

        <!-- Verified Customer Reviews -->
        <div style="margin-top: 20px; padding-top: 16px; border-top: 1px solid var(--border-subtle);">
          <div style="font-size: 0.82rem; font-weight: 800; margin-bottom: 10px;">★ Verified Customer Reviews</div>
          <div id="pdpReviewsList" style="display: flex; flex-direction: column; gap: 10px; font-size: 0.8rem;"></div>
          <div style="margin-top: 12px; display: flex; gap: 8px;">
            <input type="text" id="newReviewInput" placeholder="Write a verified review..." style="flex: 1; padding: 7px 12px; border: 1px solid var(--border-subtle); border-radius: 6px; font-size: 0.78rem;" />
            <button onclick="VEXA_APP.submitReview()" style="background: var(--gold-primary); color: #121212; border: none; padding: 7px 14px; border-radius: 6px; font-size: 0.76rem; font-weight: 700; cursor: pointer;">Post</button>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- ==================== 10. CHECKOUT & ORDER TRACKING MODAL ==================== -->
  <div class="checkout-modal-overlay" id="checkoutModalOverlay" onclick="if(event.target === this) VEXA_APP.closeCheckoutModal()">
    <div class="checkout-modal">
      <button class="close-pdp-btn" onclick="VEXA_APP.closeCheckoutModal()">&times;</button>

      <div class="checkout-steps-nav">
        <div class="checkout-step-pill active" id="chkStepPill1"><span class="step-badge">1</span> Delivery Address</div>
        <div class="checkout-step-pill" id="chkStepPill2"><span class="step-badge">2</span> Payment Gateway</div>
        <div class="checkout-step-pill" id="chkStepPill3"><span class="step-badge">3</span> Track & Invoice</div>
      </div>

      <div id="checkoutStep1">
        <h3 style="font-size: 1.05rem; font-weight: 800; margin-bottom: 14px;">Shipping & Contact Details</h3>
        <div class="form-row">
          <div class="form-group"><label class="form-label">Full Name</label><input type="text" class="form-control" id="shipName" value="Harsh Seth" /></div>
          <div class="form-group"><label class="form-label">Phone Number</label><input type="text" class="form-control" id="shipPhone" value="+91 98765 43210" /></div>
        </div>
        <div class="form-group"><label class="form-label">Street Address / Landmark</label><input type="text" class="form-control" id="shipAddress" value="Villa 14, Royal Palm Residences, C-Scheme" /></div>
        <div class="form-row">
          <div class="form-group"><label class="form-label">City</label><input type="text" class="form-control" id="shipCity" value="Jaipur" /></div>
          <div class="form-group"><label class="form-label">Pincode</label><input type="text" class="form-control" id="shipPincode" value="302001" /></div>
        </div>
        <button class="btn-checkout" onclick="VEXA_APP.nextCheckoutStep(2)" style="margin-top: 8px;">CONTINUE TO PAYMENT</button>
      </div>

      <div id="checkoutStep2" style="display: none;">
        <h3 style="font-size: 1.05rem; font-weight: 800; margin-bottom: 14px;">Select Payment Gateway</h3>
        <div style="display: flex; flex-direction: column; gap: 10px; margin-bottom: 18px;">
          <label style="display: flex; align-items: center; gap: 12px; padding: 12px; border: 1px solid var(--gold-primary); background: #FAF7EE; border-radius: var(--radius-sm); cursor: pointer;">
            <input type="radio" name="paymentOption" value="UPI" checked />
            <div><strong>Instant UPI / QR (GPay, PhonePe, Paytm)</strong><div style="font-size: 0.72rem; color: #8E6924;">Cryptographic Razorpay instant verification</div></div>
          </label>
          <label style="display: flex; align-items: center; gap: 12px; padding: 12px; border: 1px solid var(--border-subtle); border-radius: var(--radius-sm); cursor: pointer;">
            <input type="radio" name="paymentOption" value="CARD" />
            <div><strong>Credit / Debit Card / NetBanking</strong><div style="font-size: 0.72rem; color: var(--color-text-muted);">Visa, MasterCard, RuPay, HDFC, ICICI</div></div>
          </label>
          <label style="display: flex; align-items: center; gap: 12px; padding: 12px; border: 1px solid var(--border-subtle); border-radius: var(--radius-sm); cursor: pointer;">
            <input type="radio" name="paymentOption" value="COD" />
            <div><strong>Cash on Delivery (COD)</strong><div style="font-size: 0.72rem; color: var(--color-text-muted);">Available across Jaipur & Indian Metros</div></div>
          </label>
        </div>
        <div style="display: flex; gap: 10px;">
          <button onclick="VEXA_APP.nextCheckoutStep(1)" style="flex: 1; background: #F1F1F3; border: 1px solid var(--border-subtle); padding: 12px; border-radius: var(--radius-full); font-weight: 700; cursor: pointer;">BACK</button>
          <button class="btn-checkout" onclick="VEXA_APP.placeOrder()" style="flex: 2;">PAY NOW & PLACE ORDER</button>
        </div>
      </div>

      <div id="checkoutStep3" style="display: none; text-align: center;">
        <div style="width: 54px; height: 54px; background: var(--tag-mint-bg); color: var(--tag-mint); border-radius: var(--radius-full); display: flex; align-items: center; justify-content: center; margin: 0 auto 12px; font-size: 1.6rem;">✓</div>
        <h3 style="font-size: 1.3rem; font-weight: 800; color: var(--color-charcoal);">Order Tracking & Summary</h3>
        <p style="font-size: 0.84rem; color: var(--color-text-muted); margin-top: 4px;">Order ID: <strong id="placedOrderId">VEXA-2026-90412</strong> • Status: <strong id="placedOrderStatus" style="color: #15803D;">CONFIRMED</strong></p>

        <div class="timeline-container">
          <div class="timeline-steps">
            <div class="timeline-step completed"><div class="timeline-icon">✓</div><div class="timeline-step-label">Order Placed</div><div class="timeline-step-date">Confirmed</div></div>
            <div class="timeline-step active"><div class="timeline-icon">🧵</div><div class="timeline-step-label">Packed</div><div class="timeline-step-date">Jaipur Atelier</div></div>
            <div class="timeline-step"><div class="timeline-icon">📦</div><div class="timeline-step-label">Shipped</div><div class="timeline-step-date">Bluedart</div></div>
            <div class="timeline-step"><div class="timeline-icon">🚚</div><div class="timeline-step-label">Out for Delivery</div><div class="timeline-step-date">1-2 Days</div></div>
            <div class="timeline-step"><div class="timeline-icon">🏠</div><div class="timeline-step-label">Delivered</div><div class="timeline-step-date">Verified</div></div>
          </div>
        </div>

        <div style="display: flex; justify-content: center; gap: 10px; flex-wrap: wrap;">
          <button onclick="VEXA_APP.downloadInvoice()" style="background: #FFFFFF; border: 1px solid var(--color-charcoal); color: var(--color-charcoal); padding: 10px 20px; border-radius: var(--radius-full); font-weight: 700; font-size: 0.78rem; cursor: pointer;">🖨️ DOWNLOAD PDF INVOICE</button>
          <button onclick="VEXA_APP.requestReturn()" style="background: #FFF1F2; border: 1px solid #FECDD3; color: #9F1239; padding: 10px 20px; border-radius: var(--radius-full); font-weight: 700; font-size: 0.78rem; cursor: pointer;">↺ RETURN / EXCHANGE</button>
          <button class="btn-checkout" onclick="VEXA_APP.closeCheckoutModal()" style="width: auto; padding: 10px 24px;">CONTINUE SHOPPING</button>
        </div>
      </div>
    </div>
  </div>

  <!-- ==================== 11. ADMIN COMMAND ROOM MODAL ==================== -->
  <div class="admin-modal-overlay" id="adminModalOverlay" onclick="if(event.target === this) VEXA_APP.closeAdminModal()">
    <div class="admin-panel">
      <button class="close-pdp-btn" onclick="VEXA_APP.closeAdminModal()">&times;</button>

      <div style="display: flex; align-items: center; justify-content: space-between; border-bottom: 1px solid var(--border-subtle); padding-bottom: 14px; flex-wrap: wrap; gap: 10px;">
        <div>
          <h2 style="font-size: 1.4rem; font-weight: 800; color: var(--color-charcoal);">VEXA Command Room</h2>
          <p style="font-size: 0.8rem; color: var(--gold-primary); font-weight: 600;">Atelier Jaipur Inventory, Revenue Analytics & Order Controls</p>
        </div>
        <button onclick="VEXA_APP.addNewProductPrompt()" class="btn-gold" style="padding: 9px 18px; font-size: 0.76rem;">+ ADD NEW PIECE</button>
      </div>

      <div class="admin-metrics-grid">
        <div class="metric-card" style="border-left: 4px solid var(--gold-primary);"><div class="metric-label">Gross Revenue</div><div class="metric-val" id="adminRevenue">₹18,42,800</div></div>
        <div class="metric-card" style="border-left: 4px solid var(--tag-mint);"><div class="metric-label">Orders Fulfilled</div><div class="metric-val" id="adminOrdersCount">48</div></div>
        <div class="metric-card" style="border-left: 4px solid var(--tag-lavender);"><div class="metric-label">Active SKUs</div><div class="metric-val" id="adminSkuCount">1,100</div></div>
        <div class="metric-card" style="border-left: 4px solid var(--tag-coral);"><div class="metric-label">Low Stock Alerts</div><div class="metric-val" id="adminLowStockCount" style="color: #DC2626;">0</div></div>
      </div>

      <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 12px; gap: 12px; flex-wrap: wrap;">
        <h3 style="font-size: 1rem; font-weight: 800;">Live Atelier Inventory (<span id="adminTotalCount">1,100</span> SKUs)</h3>
        <input type="text" placeholder="Search 1,100 products by name, category or SKU..." oninput="VEXA_APP.searchAdminTable(this.value)" style="padding: 7px 14px; border: 1px solid var(--border-subtle); border-radius: 99px; font-size: 0.8rem; width: 300px; max-width: 100%;" />
      </div>
      <div style="overflow-x: auto;">
        <table class="admin-table">
          <thead><tr><th>Image</th><th>Product Name</th><th>Category</th><th>Price</th><th>Stock</th><th>Status</th><th>Actions</th></tr></thead>
          <tbody id="adminInventoryTable"></tbody>
        </table>
      </div>
    </div>
  </div>

  <div class="vexa-toast" id="vexaToast"></div>

  <!-- ==================== 12. FOOTER ==================== -->
  <footer class="vexa-footer">
    <div class="footer-inner">
      <div>
        <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 12px;">
          <div style="width: 30px; height: 30px;">
            <svg viewBox="0 0 100 100" width="100%" height="100%" xmlns="http://www.w3.org/2000/svg">
              <polygon points="50,92 12,24 24,14 50,68" fill="#C5A059" />
              <polygon points="50,92 88,24 76,14 50,68" fill="#D8C18B" />
              <polygon points="50,8 59,24 50,40 41,24" fill="#EADBBA" />
            </svg>
          </div>
          <span style="font-size: 1.15rem; font-weight: 800; letter-spacing: 0.16em;">VEXA</span>
        </div>
        <p style="font-size: 0.82rem; color: #94A3B8; max-width: 320px; line-height: 1.6;">
          VEXA | CLOTHING COLLECTIVE | JAIPUR.<br />Architectural minimalism, luxury intimates, pure single-origin fabrics & royal Rajasthan tailoring.
        </p>
        <button onclick="VEXA_APP.replaySplash()" style="margin-top: 14px; background: transparent; border: 1px solid #3F3F46; color: var(--gold-light); padding: 6px 14px; border-radius: var(--radius-full); font-size: 0.72rem; cursor: pointer;">✨ Replay Liquid Wave Splash</button>
      </div>
      <div>
        <h4 style="font-size: 0.82rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.1em; margin-bottom: 12px; color: var(--gold-primary);">Departments</h4>
        <p style="font-size: 0.8rem; color: #94A3B8; margin-bottom: 7px; cursor: pointer;" onclick="VEXA_APP.filterCategory('lingerie'); VEXA_APP.scrollToCatalog()">Women's Lingerie, Bras & Panties</p>
        <p style="font-size: 0.8rem; color: #94A3B8; margin-bottom: 7px; cursor: pointer;" onclick="VEXA_APP.filterCategory('mens-innerwear'); VEXA_APP.scrollToCatalog()">Men's Luxury Innerwear</p>
        <p style="font-size: 0.8rem; color: #94A3B8; margin-bottom: 7px; cursor: pointer;" onclick="VEXA_APP.filterCategory('oversized-tees'); VEXA_APP.scrollToCatalog()">Oversized Heavyweight Tees</p>
        <p style="font-size: 0.8rem; color: #94A3B8; cursor: pointer;" onclick="VEXA_APP.filterCategory('bandhgalas'); VEXA_APP.scrollToCatalog()">Jaipur Heritage Bandhgalas</p>
      </div>
      <div>
        <h4 style="font-size: 0.82rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.1em; margin-bottom: 12px; color: var(--gold-primary);">Atelier Jaipur</h4>
        <p style="font-size: 0.8rem; color: #94A3B8; margin-bottom: 7px;">C-Scheme, Ashok Nagar, Jaipur</p>
        <p style="font-size: 0.8rem; color: #94A3B8; margin-bottom: 7px;">Rajasthan 302001, India</p>
        <p style="font-size: 0.8rem; color: #94A3B8;">sethharsh0010@gmail.com</p>
      </div>
      <div>
        <h4 style="font-size: 0.82rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.1em; margin-bottom: 12px; color: var(--gold-primary);">Security Guarantee</h4>
        <p style="font-size: 0.8rem; color: #94A3B8; line-height: 1.6;">🔒 256-bit SSL Cryptographic Checkout.<br />Razorpay Webhook Verified.<br />Zero frontend price tampering.</p>
      </div>
    </div>
    <div style="max-width: 1400px; margin: 18px auto 0; font-size: 0.72rem; color: #64748B; text-align: center;">
      © 2026 VEXA CLOTHING COLLECTIVE JAIPUR. ALL RIGHTS RESERVED. FOUNDED BY HARSH.
    </div>
  </footer>

  <script>
'@

$htmlFoot = @'
    const HERO_SLIDES = [
      {
        tag: "✨ NEW SEASON ATELIER DROP",
        heading: "Architectural Heavyweight Silhouettes",
        subtext: "1,100+ luxury clothing & innerwear pieces crafted in Jaipur. Use code VEXA10 for instant privilege.",
        img: "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=1600&q=80",
        cat: "all"
      },
      {
        tag: "🔥 VEXA INTIMATES JAIPUR",
        heading: "Luxury Lingerie, Bras & Seamless Innerwear",
        subtext: "Chantilly lace bralettes, invisible laser-cut panties & pure Supima cotton briefs. Extra 20% off with INNERWEAR20.",
        img: "https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=1600&q=80",
        cat: "lingerie"
      },
      {
        tag: "👑 ROYAL FESTIVE COLLECTION",
        heading: "Handspun Matka Silk Bandhgalas & Selvedge",
        subtext: "Heirloom Jaipur craftsmanship with hand-cast brass monogram buttons. Save 25% with FESTIVE25.",
        img: "https://images.unsplash.com/photo-1594938298603-c8148c4dae35?auto=format&fit=crop&w=1600&q=80",
        cat: "bandhgalas"
      }
    ];

    const VEXA_APP = {
      products: typeof VEXA_DATABASE !== 'undefined' ? VEXA_DATABASE : [],
      filteredProducts: [],
      cart: [],
      wishlist: [],
      orders: [],
      reviewsMap: {},
      activeCategory: 'all',
      activeSubCategory: 'all',
      wishlistOnly: false,
      searchQuery: '',
      activeSizes: [],
      activeColors: [],
      maxPrice: 25000,
      minDiscount: 0,
      minRating: 0,
      sortBy: 'recommended',
      appliedCoupon: null,
      currentPdpProduct: null,
      selectedPdpSize: 'M',
      selectedPdpColor: '',
      currentPage: 1,
      itemsPerPage: 24,
      loadMoreCount: 0,
      heroIndex: 0,
      splashTimerId: null,

      init() {
        try {
          this.loadLocalStorage();
          this.runLiquidSplash();
          this.renderCatalog();
          this.initDealTimer();
          this.initHeroCarousel();
          this.initSearch();
          this.updateBadges();
        } catch (err) {
          console.error("VEXA init error:", err);
          this.finishSplashNow();
        }
      },

      // 1. TIME-BASED 60FPS LIQUID SPLASH SCREEN (GUARANTEED NEVER TO FREEZE)
      runLiquidSplash() {
        const splashScreen = document.getElementById('splashScreen');
        const progressBar = document.getElementById('splashProgressBar');
        const canvas = document.getElementById('liquidWaveCanvas');

        if (!splashScreen) return;
        splashScreen.classList.remove('docked', 'docking');

        if (this.splashTimerId) clearTimeout(this.splashTimerId);
        // Hard fail-safe: always reveal main dashboard within 2.1s max
        this.splashTimerId = setTimeout(() => this.finishSplashNow(), 2100);

        const startTime = performance.now();
        const duration = 1350;
        let ctx = null;
        let width = window.innerWidth;
        let height = window.innerHeight;

        if (canvas && canvas.getContext) {
          ctx = canvas.getContext('2d');
          canvas.width = width;
          canvas.height = height;
        }

        const drawFrame = (now) => {
          const elapsed = now - startTime;
          const pct = Math.min(100, (elapsed / duration) * 100);

          if (progressBar) progressBar.style.width = pct + '%';

          if (ctx) {
            ctx.clearRect(0, 0, width, height);
            const step = elapsed * 0.004;
            const grad = ctx.createLinearGradient(0, 0, width, height);
            grad.addColorStop(0, '#FFFFFF');
            grad.addColorStop(0.45, '#FAF7EE');
            grad.addColorStop(0.8, '#F4EED8');
            grad.addColorStop(1, '#EADBBA');

            ctx.fillStyle = grad;
            ctx.beginPath();
            ctx.moveTo(0, height);
            for (let x = 0; x <= width; x += 20) {
              const y = height * 0.56 + Math.sin(x * 0.005 + step) * 26 + Math.cos(x * 0.009 - step * 0.8) * 18;
              ctx.lineTo(x, y);
            }
            ctx.lineTo(width, height);
            ctx.closePath();
            ctx.fill();

            ctx.fillStyle = 'rgba(197, 160, 89, 0.14)';
            ctx.beginPath();
            ctx.moveTo(0, height);
            for (let x = 0; x <= width; x += 24) {
              const y = height * 0.62 + Math.sin(x * 0.007 - step * 1.2) * 30;
              ctx.lineTo(x, y);
            }
            ctx.lineTo(width, height);
            ctx.closePath();
            ctx.fill();
          }

          if (pct < 100 && !splashScreen.classList.contains('docked')) {
            requestAnimationFrame(drawFrame);
          } else {
            this.finishSplashNow();
          }
        };

        requestAnimationFrame(drawFrame);
      },

      finishSplashNow() {
        const splashScreen = document.getElementById('splashScreen');
        if (!splashScreen || splashScreen.classList.contains('docked')) return;
        if (this.splashTimerId) {
          clearTimeout(this.splashTimerId);
          this.splashTimerId = null;
        }
        splashScreen.classList.add('docking');
        setTimeout(() => {
          splashScreen.classList.add('docked');
        }, 480);
      },

      replaySplash() {
        window.scrollTo({ top: 0, behavior: 'smooth' });
        this.runLiquidSplash();
      },

      // 2. HERO CAROUSEL
      initHeroCarousel() {
        setInterval(() => {
          this.setHeroSlide((this.heroIndex + 1) % HERO_SLIDES.length);
        }, 5500);
      },

      setHeroSlide(idx) {
        this.heroIndex = idx;
        const slide = HERO_SLIDES[idx];
        if (!slide) return;
        document.getElementById('heroTag').textContent = slide.tag;
        document.getElementById('heroHeading').textContent = slide.heading;
        document.getElementById('heroSubtext').textContent = slide.subtext;
        document.getElementById('heroBgImg').src = slide.img;
        document.getElementById('heroCtaBtn').onclick = () => {
          this.filterCategory(slide.cat);
          this.scrollToCatalog();
        };
        document.querySelectorAll('.hero-dot').forEach((d, i) => d.classList.toggle('active', i === idx));
      },

      scrollToCatalog() {
        const el = document.getElementById('catalogSection');
        if (el) el.scrollIntoView({ behavior: 'smooth' });
      },

      // 3. CATALOG RENDERING & PAGINATION
      renderCatalog() {
        const grid = document.getElementById('productsGrid');
        if (!grid) return;

        const wishlistBanner = document.getElementById('wishlistBanner');
        if (wishlistBanner) wishlistBanner.style.display = this.wishlistOnly ? 'flex' : 'none';

        this.filteredProducts = this.products.filter(item => {
          if (this.wishlistOnly && !this.wishlist.includes(item.id)) return false;
          if (this.activeCategory !== 'all' && item.category !== this.activeCategory) return false;
          if (this.activeSubCategory !== 'all' && item.subCategory !== this.activeSubCategory) return false;

          if (this.searchQuery) {
            const q = this.searchQuery.toLowerCase();
            const hit = item.name.toLowerCase().includes(q) ||
                        item.categoryName.toLowerCase().includes(q) ||
                        item.description.toLowerCase().includes(q);
            if (!hit) return false;
          }

          const currentPrice = Math.round(item.basePrice * (100 - item.discountPercent) / 100);
          if (currentPrice > this.maxPrice) return false;
          if (item.discountPercent < this.minDiscount) return false;

          if (this.activeSizes.length > 0) {
            const hasSize = this.activeSizes.some(s => item.sizes && item.sizes.includes(s));
            if (!hasSize) return false;
          }

          if (this.activeColors.length > 0) {
            const hasColor = this.activeColors.some(c => item.colors && item.colors.includes(c));
            if (!hasColor) return false;
          }

          if (this.minRating > 0 && item.rating < this.minRating) return false;
          return true;
        });

        if (this.sortBy === 'price-asc') {
          this.filteredProducts.sort((a, b) => (a.basePrice * (100 - a.discountPercent)) - (b.basePrice * (100 - b.discountPercent)));
        } else if (this.sortBy === 'price-desc') {
          this.filteredProducts.sort((a, b) => (b.basePrice * (100 - b.discountPercent)) - (a.basePrice * (100 - a.discountPercent)));
        } else if (this.sortBy === 'rating') {
          this.filteredProducts.sort((a, b) => b.rating - a.rating);
        } else if (this.sortBy === 'newest') {
          this.filteredProducts.reverse();
        }

        const totalFiltered = this.filteredProducts.length;
        document.getElementById('displayedProductsCount').textContent = totalFiltered.toLocaleString('en-IN');

        if (totalFiltered === 0) {
          grid.innerHTML = `
            <div style="grid-column: 1 / -1; text-align: center; padding: 60px 20px; color: var(--color-text-muted);">
              <h3>No clothing or innerwear pieces match your exact filters.</h3>
              <p style="margin-top: 8px;">Try adjusting price range, sizes, or clearing search.</p>
              <button onclick="VEXA_APP.resetFilters()" style="margin-top: 16px; background: var(--color-charcoal); color: #FFF; border: none; padding: 10px 22px; border-radius: var(--radius-full); cursor: pointer; font-weight: 700;">
                Reset All Filters
              </button>
            </div>
          `;
          document.getElementById('paginationControls').innerHTML = '';
          document.getElementById('loadMoreBtn').style.display = 'none';
          document.getElementById('paginationSummary').textContent = 'Showing 0 pieces';
          return;
        }

        const startIndex = (this.currentPage - 1) * this.itemsPerPage;
        const endIndex = Math.min(totalFiltered, startIndex + this.itemsPerPage + this.loadMoreCount);
        const visibleSlice = this.filteredProducts.slice(startIndex, endIndex);

        grid.innerHTML = visibleSlice.map(p => {
          const finalPrice = Math.round(p.basePrice * (100 - p.discountPercent) / 100);
          const isWish = this.wishlist.includes(p.id);
          const defaultSize = p.sizes && p.sizes.length ? p.sizes[0] : 'M';

          return `
            <div class="product-card">
              <div class="product-thumb-wrapper" onclick="VEXA_APP.openPdp('${p.id}')">
                <img src="${p.image}" alt="${this.escapeHtml(p.name)}" class="product-thumb-img" loading="lazy" />
                <div class="card-badges-stack">
                  <span class="badge-pill ${p.tagColor}">${this.escapeHtml(p.tag)}</span>
                </div>
                <button class="card-wishlist-btn ${isWish ? 'wishlisted' : ''}" onclick="event.stopPropagation(); VEXA_APP.toggleWishlist('${p.id}')" title="Save Piece">
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="${isWish ? '#E11D48' : 'none'}" stroke="currentColor" stroke-width="2">
                    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                  </svg>
                </button>
              </div>
              <div class="product-details-body">
                <span class="product-brand-tag">${this.escapeHtml(p.brand)}</span>
                <h3 class="product-name" onclick="VEXA_APP.openPdp('${p.id}')">${this.escapeHtml(p.name)}</h3>
                <div class="product-rating-row">
                  <span class="rating-star-badge">★ ${p.rating}</span>
                  <span class="rating-count">(${p.reviewCount})</span>
                  <span style="margin-left: auto; font-size: 0.72rem; color: #15803D; font-weight: 600;">⚡ Stock: ${p.stock}</span>
                </div>
                <div class="product-price-row">
                  <span class="current-price">₹${finalPrice.toLocaleString('en-IN')}</span>
                  <span class="original-price">₹${p.basePrice.toLocaleString('en-IN')}</span>
                  <span class="discount-percent">${p.discountPercent}% OFF</span>
                </div>
                <button class="btn-add-cart" onclick="VEXA_APP.addToCart('${p.id}', '${defaultSize}')">
                  ADD TO BAG (${defaultSize})
                </button>
              </div>
            </div>
          `;
        }).join('');

        this.renderPaginationControls(totalFiltered, startIndex + 1, endIndex);
      },

      renderPaginationControls(total, fromItem, toItem) {
        const totalPages = Math.ceil(total / this.itemsPerPage);
        const container = document.getElementById('paginationControls');
        const loadMoreBtn = document.getElementById('loadMoreBtn');
        const summary = document.getElementById('paginationSummary');

        summary.textContent = `Showing ${fromItem} - ${toItem} of ${total.toLocaleString('en-IN')} luxury pieces`;
        loadMoreBtn.style.display = toItem >= total ? 'none' : 'block';

        let html = '';
        if (totalPages > 1) {
          html += `<button onclick="VEXA_APP.setPage(${Math.max(1, this.currentPage - 1)})" style="padding: 6px 12px; border: 1px solid var(--border-subtle); background: var(--bg-surface); border-radius: 6px; font-weight: 700; cursor: pointer;">← Prev</button>`;
          const startPage = Math.max(1, this.currentPage - 2);
          const endPage = Math.min(totalPages, startPage + 4);
          for (let p = startPage; p <= endPage; p++) {
            html += `<button onclick="VEXA_APP.setPage(${p})" style="padding: 6px 12px; border: 1px solid ${this.currentPage === p ? 'var(--gold-primary)' : 'var(--border-subtle)'}; background: ${this.currentPage === p ? 'var(--color-charcoal)' : 'var(--bg-surface)'}; color: ${this.currentPage === p ? '#FFF' : 'inherit'}; border-radius: 6px; font-weight: 700; cursor: pointer;">${p}</button>`;
          }
          if (endPage < totalPages) {
            html += `<span style="padding: 4px;">...</span>`;
            html += `<button onclick="VEXA_APP.setPage(${totalPages})" style="padding: 6px 12px; border: 1px solid var(--border-subtle); background: var(--bg-surface); border-radius: 6px; font-weight: 700; cursor: pointer;">${totalPages}</button>`;
          }
          html += `<button onclick="VEXA_APP.setPage(${Math.min(totalPages, this.currentPage + 1)})" style="padding: 6px 12px; border: 1px solid var(--border-subtle); background: var(--bg-surface); border-radius: 6px; font-weight: 700; cursor: pointer;">Next →</button>`;
        }
        container.innerHTML = html;
      },

      setPage(page) {
        this.currentPage = page;
        this.loadMoreCount = 0;
        this.renderCatalog();
        this.scrollToCatalog();
      },

      loadMoreItems() {
        this.loadMoreCount += this.itemsPerPage;
        this.renderCatalog();
      },

      filterCategory(cat, btn) {
        this.activeCategory = cat;
        this.activeSubCategory = 'all';
        this.wishlistOnly = false;
        this.currentPage = 1;
        this.loadMoreCount = 0;

        document.querySelectorAll('#categoryPills .category-pill').forEach(b => {
          b.classList.remove('active');
          if (!btn && b.getAttribute('onclick') && b.getAttribute('onclick').includes(`'${cat}'`)) {
            b.classList.add('active');
          }
        });
        if (btn) btn.classList.add('active');

        const subPills = document.getElementById('lingerieSubPills');
        if (subPills) subPills.style.display = cat === 'lingerie' ? 'flex' : 'none';
        document.querySelectorAll('#lingerieSubPills .category-pill').forEach((b, i) => b.classList.toggle('active', i === 0));

        this.renderCatalog();
      },

      filterSubCategory(sub, btn) {
        this.activeSubCategory = sub;
        this.currentPage = 1;
        this.loadMoreCount = 0;
        if (btn) {
          document.querySelectorAll('#lingerieSubPills .category-pill').forEach(b => b.classList.remove('active'));
          btn.classList.add('active');
        }
        this.renderCatalog();
      },

      toggleSizeFilter(size, btn) {
        if (this.activeSizes.includes(size)) {
          this.activeSizes = this.activeSizes.filter(s => s !== size);
          btn.classList.remove('active');
        } else {
          this.activeSizes.push(size);
          btn.classList.add('active');
        }
        this.currentPage = 1;
        this.loadMoreCount = 0;
        this.renderCatalog();
      },

      toggleColorFilter(color, btn) {
        if (this.activeColors.includes(color)) {
          this.activeColors = this.activeColors.filter(c => c !== color);
          btn.classList.remove('active');
        } else {
          this.activeColors.push(color);
          btn.classList.add('active');
        }
        this.currentPage = 1;
        this.loadMoreCount = 0;
        this.renderCatalog();
      },

      handlePriceSlider(val) {
        this.maxPrice = parseInt(val, 10);
        document.getElementById('priceSliderLabel').textContent = `Up to ₹${this.maxPrice.toLocaleString('en-IN')}`;
        this.currentPage = 1;
        this.loadMoreCount = 0;
        this.renderCatalog();
      },

      handleDiscountFilter(val) {
        this.minDiscount = parseInt(val, 10) || 0;
        this.currentPage = 1;
        this.loadMoreCount = 0;
        this.renderCatalog();
      },

      toggleRatingCheck(checked) {
        this.minRating = checked ? 4.5 : 0;
        this.currentPage = 1;
        this.loadMoreCount = 0;
        this.renderCatalog();
      },

      handleSortChange(val) {
        this.sortBy = val;
        this.currentPage = 1;
        this.loadMoreCount = 0;
        this.renderCatalog();
      },

      resetFilters() {
        this.activeCategory = 'all';
        this.activeSubCategory = 'all';
        this.wishlistOnly = false;
        this.searchQuery = '';
        this.activeSizes = [];
        this.activeColors = [];
        this.maxPrice = 25000;
        this.minDiscount = 0;
        this.minRating = 0;
        this.currentPage = 1;
        this.loadMoreCount = 0;

        document.getElementById('searchInput').value = '';
        document.getElementById('priceSlider').value = 25000;
        document.getElementById('priceSliderLabel').textContent = 'Up to ₹25,000';
        document.getElementById('discountFilterSelect').value = '0';
        document.getElementById('ratingCheck').checked = false;
        document.getElementById('lingerieSubPills').style.display = 'none';
        document.querySelectorAll('.size-btn, .color-swatch-btn').forEach(b => b.classList.remove('active'));
        document.querySelectorAll('#categoryPills .category-pill').forEach((b, i) => b.classList.toggle('active', i === 0));
        this.renderCatalog();
      },

      // 4. SMART SEARCH
      initSearch() {
        const input = document.getElementById('searchInput');
        const dropdown = document.getElementById('searchSuggestions');

        input.addEventListener('input', (e) => {
          const q = e.target.value.toLowerCase().trim();
          this.searchQuery = q;
          if (!q) {
            dropdown.classList.remove('open');
            this.currentPage = 1;
            this.renderCatalog();
            return;
          }

          const matches = this.products.filter(p =>
            p.name.toLowerCase().includes(q) ||
            p.categoryName.toLowerCase().includes(q) ||
            p.description.toLowerCase().includes(q)
          ).slice(0, 6);

          if (matches.length > 0) {
            dropdown.innerHTML = matches.map(m => {
              const p = Math.round(m.basePrice * (100 - m.discountPercent) / 100);
              return `
                <div class="suggestion-item" onclick="document.getElementById('searchSuggestions').classList.remove('open'); VEXA_APP.openPdp('${m.id}')">
                  <img src="${m.image}" class="suggestion-thumb" />
                  <div>
                    <div style="font-weight: 700; font-size: 0.86rem; color: var(--color-charcoal);">${this.escapeHtml(m.name)}</div>
                    <div style="font-size: 0.72rem; color: var(--gold-primary); font-weight: 600;">₹${p.toLocaleString('en-IN')} • ${this.escapeHtml(m.categoryName)}</div>
                  </div>
                </div>
              `;
            }).join('');
            dropdown.classList.add('open');
          } else {
            dropdown.innerHTML = `<div style="padding: 14px; font-size: 0.82rem; color: var(--color-text-muted);">No items matching "${this.escapeHtml(q)}"</div>`;
            dropdown.classList.add('open');
          }
        });

        input.addEventListener('keydown', (e) => {
          if (e.key === 'Enter') {
            dropdown.classList.remove('open');
            this.currentPage = 1;
            this.loadMoreCount = 0;
            this.renderCatalog();
            this.scrollToCatalog();
          }
        });

        document.addEventListener('click', (e) => {
          if (!e.target.closest('.header-search-wrapper')) {
            dropdown.classList.remove('open');
          }
        });
      },

      // 5. CART ENGINE
      addToCart(productId, size = 'M') {
        const p = this.products.find(item => item.id === productId);
        if (!p) return;

        const existing = this.cart.find(c => c.productId === productId && c.size === size);
        if (existing) {
          existing.quantity += 1;
        } else {
          const unitPrice = Math.round(p.basePrice * (100 - p.discountPercent) / 100);
          this.cart.push({
            productId: p.id,
            name: p.name,
            size: size,
            unitPrice: unitPrice,
            originalPrice: p.basePrice,
            image: p.image,
            quantity: 1
          });
        }

        this.saveLocalStorage();
        this.updateBadges();
        this.renderCartDrawer();
        this.toggleCart(true);
        this.showToast(`Added "${p.name}" (${size}) to Bag`);
      },

      updateCartQty(productId, size, change) {
        const item = this.cart.find(c => c.productId === productId && c.size === size);
        if (!item) return;
        item.quantity += change;
        if (item.quantity <= 0) {
          this.cart = this.cart.filter(c => !(c.productId === productId && c.size === size));
        }
        this.saveLocalStorage();
        this.updateBadges();
        this.renderCartDrawer();
      },

      toggleCart(open) {
        const overlay = document.getElementById('cartDrawerOverlay');
        if (open) {
          overlay.classList.add('open');
          this.renderCartDrawer();
        } else {
          overlay.classList.remove('open');
        }
      },

      renderCartDrawer() {
        const list = document.getElementById('cartItemsList');
        const countBadge = document.getElementById('cartDrawerCount');
        const subtotalEl = document.getElementById('cartSubtotalText');
        const discountRow = document.getElementById('couponDiscountRow');
        const discountEl = document.getElementById('couponDiscountText');
        const shippingEl = document.getElementById('cartShippingText');
        const totalEl = document.getElementById('cartTotalText');
        const shippingFill = document.getElementById('shippingProgressFill');
        const shippingMsg = document.getElementById('freeShippingMsg');

        const totalItems = this.cart.reduce((sum, item) => sum + item.quantity, 0);
        countBadge.textContent = totalItems;

        if (this.cart.length === 0) {
          list.innerHTML = `<div class="cart-empty-state"><p style="font-size: 0.92rem; font-weight: 600;">Your VEXA shopping bag is empty.</p><p style="font-size: 0.78rem; margin-top: 6px;">Explore our 1,100+ Jaipur luxury & intimates pieces.</p></div>`;
          subtotalEl.textContent = '₹0';
          discountRow.style.display = 'none';
          shippingEl.textContent = '₹0';
          totalEl.textContent = '₹0';
          shippingFill.style.width = '0%';
          shippingMsg.textContent = 'Add ₹1,999 for Complimentary Jaipur Express Shipping';
          return;
        }

        const rawSubtotal = this.cart.reduce((sum, i) => sum + (i.unitPrice * i.quantity), 0);

        list.innerHTML = this.cart.map(item => `
          <div class="cart-item-row">
            <img src="${item.image}" alt="${this.escapeHtml(item.name)}" class="cart-item-img" />
            <div class="cart-item-info">
              <div class="cart-item-title">${this.escapeHtml(item.name)}</div>
              <div class="cart-item-variant">Size: <strong>${this.escapeHtml(item.size)}</strong> • Jaipur Atelier</div>
              <div class="cart-item-bottom">
                <div class="qty-controls">
                  <button class="qty-btn" onclick="VEXA_APP.updateCartQty('${item.productId}', '${item.size}', -1)">-</button>
                  <span class="qty-val">${item.quantity}</span>
                  <button class="qty-btn" onclick="VEXA_APP.updateCartQty('${item.productId}', '${item.size}', 1)">+</button>
                </div>
                <div class="cart-item-price">₹${(item.unitPrice * item.quantity).toLocaleString('en-IN')}</div>
              </div>
            </div>
          </div>
        `).join('');

        let discount = 0;
        if (this.appliedCoupon) {
          discount = this.appliedCoupon.type === 'PERCENT'
            ? Math.round((rawSubtotal * this.appliedCoupon.val) / 100)
            : Math.min(rawSubtotal, this.appliedCoupon.val);
          discountRow.style.display = 'flex';
          discountEl.textContent = `-₹${discount.toLocaleString('en-IN')}`;
        } else {
          discountRow.style.display = 'none';
        }

        const discountedSubtotal = Math.max(0, rawSubtotal - discount);
        const isFreeShipping = discountedSubtotal >= 1999;
        const shippingFee = isFreeShipping ? 0 : 150;
        const finalTotal = discountedSubtotal + shippingFee;

        subtotalEl.textContent = `₹${rawSubtotal.toLocaleString('en-IN')}`;
        shippingEl.textContent = isFreeShipping ? 'FREE (Complimentary)' : '₹150';
        totalEl.textContent = `₹${finalTotal.toLocaleString('en-IN')}`;

        const progressPercent = Math.min(100, Math.round((discountedSubtotal / 1999) * 100));
        shippingFill.style.width = progressPercent + '%';
        shippingMsg.innerHTML = isFreeShipping
          ? '🎉 <strong>Complimentary Express Delivery Unlocked!</strong>'
          : `Add <strong>₹${(1999 - discountedSubtotal).toLocaleString('en-IN')}</strong> more for Complimentary Delivery`;
      },

      applyCoupon() {
        const code = document.getElementById('couponInput').value.toUpperCase().trim();
        if (code === 'VEXA10') {
          this.appliedCoupon = { code: 'VEXA10', type: 'PERCENT', val: 10 };
          this.showToast('Privilege VEXA10 applied! (10% OFF)');
        } else if (code === 'INNERWEAR20') {
          this.appliedCoupon = { code: 'INNERWEAR20', type: 'PERCENT', val: 20 };
          this.showToast('Intimates Code INNERWEAR20 applied! (20% OFF)');
        } else if (code === 'JAIPURGOLD') {
          this.appliedCoupon = { code: 'JAIPURGOLD', type: 'FLAT', val: 500 };
          this.showToast('JAIPURGOLD applied! (Flat ₹500 OFF)');
        } else if (code === 'FESTIVE25') {
          this.appliedCoupon = { code: 'FESTIVE25', type: 'PERCENT', val: 25 };
          this.showToast('FESTIVE25 applied! (25% OFF)');
        } else {
          this.showToast('Invalid promo code. Try VEXA10, INNERWEAR20, or FESTIVE25');
          return;
        }
        this.renderCartDrawer();
      },

      // 6. PDP MODAL + ZOOM + REVIEWS
      openPdp(productId) {
        const p = this.products.find(item => item.id === productId);
        if (!p) return;
        this.currentPdpProduct = p;
        this.selectedPdpSize = p.sizes && p.sizes.length ? p.sizes[0] : 'M';
        this.selectedPdpColor = p.colors && p.colors.length ? p.colors[0] : '#C5A059';

        document.getElementById('pdpMainImg').src = p.image;
        document.getElementById('pdpTitle').textContent = p.name;
        document.getElementById('pdpBrand').textContent = `${p.brand.toUpperCase()} • ${p.categoryName.toUpperCase()}`;

        const finalPrice = Math.round(p.basePrice * (100 - p.discountPercent) / 100);
        document.getElementById('pdpPrice').textContent = `₹${finalPrice.toLocaleString('en-IN')}`;
        document.getElementById('pdpOriginalPrice').textContent = `₹${p.basePrice.toLocaleString('en-IN')}`;
        document.getElementById('pdpDiscount').textContent = `${p.discountPercent}% OFF`;
        document.getElementById('pdpDescription').textContent = p.description;
        document.getElementById('pdpStockAlert').textContent = p.stock <= 5
          ? `⚡ Hurry! Only ${p.stock} pieces left in Jaipur stock`
          : `✓ In Stock (${p.stock} units ready to ship from Jaipur)`;

        const thumbs = document.getElementById('pdpThumbnails');
        thumbs.innerHTML = (p.thumbnails || [p.image]).map((img, idx) => `
          <img src="${img}" class="pdp-thumb ${idx === 0 ? 'active' : ''}" onclick="VEXA_APP.switchPdpImage('${img}', this)" />
        `).join('');

        const colorContainer = document.getElementById('pdpColorSwatches');
        colorContainer.innerHTML = (p.colors || ['#C5A059']).map((c, idx) => `
          <button class="color-swatch-btn ${idx === 0 ? 'active' : ''}" style="background: ${c};" onclick="VEXA_APP.selectPdpColor('${c}', this)"></button>
        `).join('');

        const sizeContainer = document.getElementById('pdpSizeButtons');
        sizeContainer.innerHTML = (p.sizes || ['M']).map((s, idx) => `
          <button class="size-btn ${idx === 0 ? 'active' : ''}" onclick="VEXA_APP.selectPdpSize('${s}', this)">${s}</button>
        `).join('');

        this.renderPdpReviews(p.id);
        document.getElementById('pdpPincodeResult').innerHTML = '';
        document.getElementById('pdpModalOverlay').classList.add('open');
      },

      handlePdpZoom(e, container) {
        const img = document.getElementById('pdpMainImg');
        const rect = container.getBoundingClientRect();
        const x = ((e.clientX - rect.left) / rect.width) * 100;
        const y = ((e.clientY - rect.top) / rect.height) * 100;
        img.style.transformOrigin = `${x}% ${y}%`;
        img.style.transform = 'scale(1.65)';
      },

      resetPdpZoom() {
        const img = document.getElementById('pdpMainImg');
        img.style.transform = 'scale(1)';
      },

      switchPdpImage(src, el) {
        document.getElementById('pdpMainImg').src = src;
        document.querySelectorAll('.pdp-thumb').forEach(t => t.classList.remove('active'));
        el.classList.add('active');
      },

      selectPdpColor(color, el) {
        this.selectedPdpColor = color;
        document.querySelectorAll('#pdpColorSwatches .color-swatch-btn').forEach(b => b.classList.remove('active'));
        el.classList.add('active');
      },

      selectPdpSize(size, el) {
        this.selectedPdpSize = size;
        document.querySelectorAll('#pdpSizeButtons .size-btn').forEach(b => b.classList.remove('active'));
        el.classList.add('active');
      },

      renderPdpReviews(productId) {
        const custom = this.reviewsMap[productId] || [];
        const base = [
          { name: "Ananya Rathore (Jaipur)", rating: 5, text: "Unmatched fabric softness and true-to-size tailoring. Arrived next day!" },
          { name: "Rohan Mehta (Mumbai)", rating: 5, text: "Premium packaging and gold monogram finish. Worth every rupee." }
        ];
        const all = [...custom, ...base];
        document.getElementById('pdpReviewsList').innerHTML = all.map(r => `
          <div style="background: var(--bg-elevated); padding: 10px 12px; border-radius: 8px;">
            <div style="font-weight: 700; color: var(--color-charcoal);">${this.escapeHtml(r.name)} <span style="color: #D97706;">★★★★★</span></div>
            <div style="color: var(--color-text-body); margin-top: 2px;">${this.escapeHtml(r.text)}</div>
          </div>
        `).join('');
      },

      submitReview() {
        if (!this.currentPdpProduct) return;
        const input = document.getElementById('newReviewInput');
        const text = input.value.trim();
        if (text.length < 4) {
          this.showToast('Please write at least 4 characters.');
          return;
        }
        const pid = this.currentPdpProduct.id;
        if (!this.reviewsMap[pid]) this.reviewsMap[pid] = [];
        this.reviewsMap[pid].unshift({ name: "Verified VEXA Buyer", rating: 5, text });
        input.value = '';
        this.renderPdpReviews(pid);
        this.showToast('Thank you! Your review is live.');
      },

      openSizeGuideModal() {
        document.getElementById('sizeGuideModalOverlay').classList.add('open');
      },

      checkPincode() {
        const pin = document.getElementById('pdpPincodeInput').value.trim();
        const res = document.getElementById('pdpPincodeResult');
        if (!/^\d{6}$/.test(pin)) {
          res.innerHTML = '<span style="color: #DC2626;">Please enter a valid 6-digit Indian pincode.</span>';
          return;
        }
        res.innerHTML = pin.startsWith('302')
          ? '<span style="color: #15803D;">✓ Jaipur Express Serviceable: Delivery Tomorrow by 7 PM! (Free COD Available)</span>'
          : '<span style="color: #15803D;">✓ Serviceable: Estimated Delivery within 2-3 Days via Bluedart Express Air.</span>';
      },

      addCurrentPdpToCart() {
        if (!this.currentPdpProduct) return;
        this.addToCart(this.currentPdpProduct.id, this.selectedPdpSize);
        this.closePdpModal();
      },

      addBundleToCart() {
        if (this.currentPdpProduct) {
          this.addToCart(this.currentPdpProduct.id, this.selectedPdpSize);
        }
        const companion = this.currentPdpProduct && this.currentPdpProduct.category === 'lingerie' ? 'vexa-pnt-001' : 'vexa-den-001';
        this.addToCart(companion, 'M');
        this.closePdpModal();
        this.showToast('Complete Jaipur Bundle added to Bag!');
      },

      closePdpModal() {
        document.getElementById('pdpModalOverlay').classList.remove('open');
      },

      // 7. CHECKOUT & ORDERS
      openCheckoutModal() {
        if (this.cart.length === 0) {
          this.showToast('Add items to your bag before checking out.');
          return;
        }
        this.toggleCart(false);
        this.nextCheckoutStep(1);
        document.getElementById('checkoutModalOverlay').classList.add('open');
      },

      nextCheckoutStep(step) {
        document.getElementById('checkoutStep1').style.display = step === 1 ? 'block' : 'none';
        document.getElementById('checkoutStep2').style.display = step === 2 ? 'block' : 'none';
        document.getElementById('checkoutStep3').style.display = step === 3 ? 'block' : 'none';
        document.getElementById('chkStepPill1').classList.toggle('active', step >= 1);
        document.getElementById('chkStepPill2').classList.toggle('active', step >= 2);
        document.getElementById('chkStepPill3').classList.toggle('active', step === 3);
      },

      placeOrder() {
        const orderId = `VEXA-2026-${Math.floor(10000 + Math.random() * 90000)}`;
        const name = document.getElementById('shipName').value.trim() || 'Harsh Seth';
        const total = document.getElementById('cartTotalText').textContent || '₹2,499';
        this.orders.unshift({ id: orderId, name, total, status: 'CONFIRMED', date: new Date().toLocaleDateString('en-IN') });
        document.getElementById('placedOrderId').textContent = orderId;
        document.getElementById('placedOrderStatus').textContent = 'CONFIRMED';

        this.cart = [];
        this.appliedCoupon = null;
        this.saveLocalStorage();
        this.updateBadges();
        this.nextCheckoutStep(3);
        this.showToast(`Order ${orderId} Confirmed!`);
      },

      openOrdersModal() {
        const latest = this.orders[0] || { id: 'VEXA-2026-90412', status: 'PACKED AT JAIPUR ATELIER' };
        document.getElementById('placedOrderId').textContent = latest.id;
        document.getElementById('placedOrderStatus').textContent = latest.status;
        this.nextCheckoutStep(3);
        document.getElementById('checkoutModalOverlay').classList.add('open');
      },

      downloadInvoice() {
        window.print();
      },

      requestReturn() {
        const reason = prompt('Reason for 1-Click Return / Exchange (e.g. Size exchange to L):', 'Need size exchange');
        if (reason) {
          document.getElementById('placedOrderStatus').textContent = 'RETURN / EXCHANGE REQUESTED';
          this.showToast('Pickup scheduled! Courier will arrive within 24 hours.');
        }
      },

      closeCheckoutModal() {
        document.getElementById('checkoutModalOverlay').classList.remove('open');
      },

      // 8. ADMIN PANEL
      openAdminModal() {
        document.getElementById('adminTotalCount').textContent = this.products.length.toLocaleString('en-IN');
        document.getElementById('adminSkuCount').textContent = this.products.length.toLocaleString('en-IN');
        document.getElementById('adminLowStockCount').textContent = this.products.filter(p => p.stock < 5).length;
        this.renderAdminInventoryTable();
        document.getElementById('adminModalOverlay').classList.add('open');
      },

      renderAdminInventoryTable(filterQuery = '') {
        const tbody = document.getElementById('adminInventoryTable');
        const q = filterQuery.toLowerCase().trim();
        const filtered = q
          ? this.products.filter(p => p.name.toLowerCase().includes(q) || p.id.toLowerCase().includes(q) || p.categoryName.toLowerCase().includes(q)).slice(0, 60)
          : this.products.slice(0, 40);

        tbody.innerHTML = filtered.map(p => {
          const price = Math.round(p.basePrice * (100 - p.discountPercent) / 100);
          return `
            <tr>
              <td><img src="${p.image}" style="width: 38px; height: 46px; object-fit: cover; border-radius: 4px;" /></td>
              <td><strong>${this.escapeHtml(p.name)}</strong><br /><span style="font-size: 0.68rem; color: #718096;">${p.id}</span></td>
              <td>${this.escapeHtml(p.categoryName)}</td>
              <td>₹${price.toLocaleString('en-IN')}</td>
              <td><strong>${p.stock}</strong></td>
              <td><span style="color: ${p.stock < 5 ? '#DC2626' : '#15803D'}; font-weight: 700;">${p.stock < 5 ? 'LOW STOCK' : 'IN STOCK'}</span></td>
              <td>
                <button onclick="VEXA_APP.editStock('${p.id}')" style="background: #F1F1F3; border: 1px solid #CBD5E1; padding: 4px 8px; border-radius: 4px; font-size: 0.72rem; cursor: pointer;">+ Stock</button>
                <button onclick="VEXA_APP.deleteProduct('${p.id}')" style="background: #FFF1F2; border: 1px solid #FECDD3; color: #DC2626; padding: 4px 8px; border-radius: 4px; font-size: 0.72rem; cursor: pointer; margin-left: 4px;">Del</button>
              </td>
            </tr>
          `;
        }).join('');
      },

      searchAdminTable(query) {
        this.renderAdminInventoryTable(query);
      },

      editStock(id) {
        const p = this.products.find(item => item.id === id);
        if (!p) return;
        const add = prompt(`Add stock units for "${p.name}":`, "10");
        if (add && !isNaN(add)) {
          p.stock += parseInt(add, 10);
          this.openAdminModal();
          this.renderCatalog();
          this.showToast(`Stock updated for "${p.name}"`);
        }
      },

      deleteProduct(id) {
        this.products = this.products.filter(p => p.id !== id);
        this.openAdminModal();
        this.renderCatalog();
        this.showToast('SKU removed from catalog.');
      },

      addNewProductPrompt() {
        const name = prompt("Enter New Clothing / Innerwear Name:", "Silk Lace Bralette & French Brief Set");
        if (!name) return;
        const price = prompt("Enter Base Price (INR):", "2499");
        if (!price || isNaN(price)) return;

        this.products.unshift({
          id: `vexa-new-${Date.now().toString().slice(-4)}`,
          name: name,
          category: "lingerie",
          categoryName: "Women's Lingerie & Innerwear",
          subCategory: "bras",
          brand: "VEXA Intimates",
          basePrice: parseInt(price, 10),
          discountPercent: 15,
          rating: 5.0,
          reviewCount: 1,
          stock: 25,
          tag: "NEW DROP",
          tagColor: "badge-lavender",
          sizes: ["32B", "34B", "36B", "36C"],
          colors: ["#C5A059", "#121212", "#E11D48"],
          image: "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=900&q=80",
          thumbnails: ["https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=900&q=80"],
          description: "Exclusive Jaipur Atelier handcrafted piece."
        });

        this.openAdminModal();
        this.renderCatalog();
        this.showToast(`Added "${name}" to Catalog!`);
      },

      closeAdminModal() {
        document.getElementById('adminModalOverlay').classList.remove('open');
      },

      // 9. WISHLIST
      toggleWishlist(productId) {
        if (this.wishlist.includes(productId)) {
          this.wishlist = this.wishlist.filter(id => id !== productId);
          this.showToast('Removed from Wishlist');
        } else {
          this.wishlist.push(productId);
          this.showToast('Saved to Wishlist ❤️');
        }
        this.saveLocalStorage();
        this.updateBadges();
        this.renderCatalog();
      },

      openWishlistView() {
        if (this.wishlist.length === 0) {
          this.showToast('Your wishlist is empty. Tap the heart icon on any piece!');
          return;
        }
        this.activeCategory = 'all';
        this.activeSubCategory = 'all';
        this.wishlistOnly = true;
        this.currentPage = 1;
        this.loadMoreCount = 0;
        this.renderCatalog();
        this.scrollToCatalog();
      },

      // 10. TIMER, TOAST, STORAGE, SECURITY HELPERS
      initDealTimer() {
        let seconds = 7 * 3600 + 42 * 60 + 19;
        setInterval(() => {
          seconds--;
          if (seconds <= 0) seconds = 24 * 3600;
          const h = Math.floor(seconds / 3600);
          const m = Math.floor((seconds % 3600) / 60);
          const s = seconds % 60;
          document.getElementById('timerHours').textContent = String(h).padStart(2, '0');
          document.getElementById('timerMinutes').textContent = String(m).padStart(2, '0');
          document.getElementById('timerSeconds').textContent = String(s).padStart(2, '0');
        }, 1000);
      },

      showToast(msg) {
        const toast = document.getElementById('vexaToast');
        toast.textContent = msg;
        toast.classList.add('show');
        clearTimeout(this._toastTimer);
        this._toastTimer = setTimeout(() => toast.classList.remove('show'), 2800);
      },

      updateBadges() {
        const cartCount = this.cart.reduce((sum, i) => sum + i.quantity, 0);
        document.getElementById('cartBadge').textContent = cartCount;
        document.getElementById('wishlistBadge').textContent = this.wishlist.length;
      },

      escapeHtml(str) {
        return String(str)
          .replace(/&/g, "&amp;")
          .replace(/</g, "&lt;")
          .replace(/>/g, "&gt;")
          .replace(/"/g, "&quot;")
          .replace(/'/g, "&#39;");
      },

      saveLocalStorage() {
        try {
          localStorage.setItem('vexa_cart', JSON.stringify(this.cart));
          localStorage.setItem('vexa_wishlist', JSON.stringify(this.wishlist));
          localStorage.setItem('vexa_orders', JSON.stringify(this.orders));
        } catch (e) {}
      },

      loadLocalStorage() {
        try {
          const c = localStorage.getItem('vexa_cart');
          const w = localStorage.getItem('vexa_wishlist');
          const o = localStorage.getItem('vexa_orders');
          if (c) this.cart = JSON.parse(c);
          if (w) this.wishlist = JSON.parse(w);
          if (o) this.orders = JSON.parse(o);
        } catch (e) {}
      }
    };

    window.addEventListener('DOMContentLoaded', () => {
      VEXA_APP.init();
    });
  </script>
</body>
</html>
'@

$finalContent = $htmlHead + "    const VEXA_DATABASE = " + $jsonProducts + ";`r`n" + $htmlFoot
$finalContent | Out-File -FilePath $htmlPath -Encoding utf8

Write-Host "Successfully rebuilt clean index.html! Size: $((Get-Item $htmlPath).Length) bytes" -ForegroundColor Green
