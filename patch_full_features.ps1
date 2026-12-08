# =====================================================================
# Script to enhance UI with:
# - Women's Lingerie (Bras & Panties) & Men's Innerwear Category Pills
# - Subcategory Pills Bar
# - Amazon-Style Pagination Controls (Page 1 of 46, Prev/Next, Load More)
# - Size Guide Modal with Bra/Panty measurement charts
# - Admin Catalog Search across all 1,100 products
# =====================================================================

$projectRoot = "C:\Users\sethh\.gemini\antigravity\scratch\vexa-ecommerce"
$htmlPath = Join-Path $projectRoot "index.html"

$html = Get-Content -Raw -Path $htmlPath -Encoding utf8

# 1. Update Category Pills in HTML to include Lingerie, Panties, Bras, and Innerwear
$oldPills = @'
  <!-- ==================== 5. QUICK CATEGORY PILLS ==================== -->
  <nav class="category-pills-bar" id="categoryPills">
    <button class="category-pill active" onclick="VEXA_APP.filterCategory('all', this)">
      All Collections <span class="pill-count" id="pillAllCount">1,100</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('oversized-tees', this)">
      Oversized Tees <span class="pill-count">3</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('straight-fit-jeans', this)">
      Straight-Fit Jeans <span class="pill-count">2</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('hoodies', this)">
      Luxury Hoodies <span class="pill-count">2</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('bandhgalas', this)">
      Royal Bandhgalas <span class="pill-count">2</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('linen-shirts', this)">
      Linen Shirts <span class="pill-count">2</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('accessories', this)">
      Calfskin Footwear <span class="pill-count">1</span>
    </button>
  </nav>
'@

$newPills = @'
  <!-- ==================== 5. QUICK CATEGORY PILLS ==================== -->
  <nav class="category-pills-bar" id="categoryPills">
    <button class="category-pill active" onclick="VEXA_APP.filterCategory('all', this)">
      All Collections <span class="pill-count" id="pillAllCount">1,100</span>
    </button>
    <button class="category-pill" onclick="VEXA_APP.filterCategory('lingerie', this)" style="border-color: #E11D48; color: #E11D48;">
      ✨ Women's Lingerie & Innerwear <span class="pill-count" style="background: #FFF1F2; color: #E11D48;">180</span>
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
      Artisanal Footwear & Accessories <span class="pill-count">80</span>
    </button>
  </nav>

  <!-- Lingerie Subcategory Pills (Bras, Panties, Sets) -->
  <div id="lingerieSubPills" style="max-width: 1400px; margin: 12px auto 0; padding: 0 24px; display: none; align-items: center; gap: 8px; flex-wrap: wrap;">
    <span style="font-size: 0.74rem; font-weight: 700; color: #E11D48; text-transform: uppercase; letter-spacing: 0.08em;">Lingerie Departments:</span>
    <button class="category-pill active" onclick="VEXA_APP.filterSubCategory('all', this)" style="padding: 5px 14px; font-size: 0.75rem;">All Lingerie (180)</button>
    <button class="category-pill" onclick="VEXA_APP.filterSubCategory('bras', this)" style="padding: 5px 14px; font-size: 0.75rem;">👙 Bras (80 Pieces)</button>
    <button class="category-pill" onclick="VEXA_APP.filterSubCategory('panties', this)" style="padding: 5px 14px; font-size: 0.75rem;">🩲 Panties & Briefs (100 Pieces)</button>
    <button class="category-pill" onclick="VEXA_APP.filterSubCategory('sleepwear', this)" style="padding: 5px 14px; font-size: 0.75rem;">🌙 Babydoll & Nightwear Sets</button>
  </div>
'@

$html = $html.Replace($oldPills, $newPills)

# 2. Add Pagination Controls and Size Guide Modal before Footer
$paginationAndModals = @'
    <!-- ==================== AMAZON-STYLE PAGINATION & LOAD MORE ==================== -->
    <div style="margin-top: 40px; display: flex; flex-direction: column; align-items: center; gap: 16px;">
      <div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap; justify-content: center;" id="paginationControls">
        <!-- Rendered by JS: Prev, Page buttons, Next -->
      </div>
      <button onclick="VEXA_APP.loadMoreItems()" id="loadMoreBtn" style="background: var(--bg-surface); border: 2px solid var(--gold-primary); color: var(--color-charcoal); font-weight: 800; font-size: 0.84rem; letter-spacing: 0.08em; text-transform: uppercase; padding: 12px 32px; border-radius: var(--radius-full); cursor: pointer; transition: all 0.2s; box-shadow: var(--shadow-sm);">
        LOAD MORE (+24 LUXURY PIECES)
      </button>
      <div style="font-size: 0.78rem; color: var(--color-text-muted);" id="paginationSummary">
        Showing 1 - 24 of 1,100 pieces
      </div>
    </div>
  </main>

  <!-- ==================== DEDICATED SIZE GUIDE MODAL (APPAREL + BRA & PANTY) ==================== -->
  <div class="pdp-modal-overlay" id="sizeGuideModalOverlay" onclick="if(event.target === this) document.getElementById('sizeGuideModalOverlay').classList.remove('open')">
    <div class="pdp-modal" style="grid-template-columns: 1fr; max-width: 720px;">
      <button class="close-pdp-btn" onclick="document.getElementById('sizeGuideModalOverlay').classList.remove('open')">&times;</button>
      <div>
        <h2 style="font-size: 1.4rem; font-weight: 800; color: var(--color-charcoal); margin-bottom: 4px;">VEXA Master Size & Measurement Guide</h2>
        <p style="font-size: 0.8rem; color: var(--gold-primary); font-weight: 700; margin-bottom: 20px;">Precision Fit for Luxury Apparel, Intimates, Bras & Panties</p>

        <!-- Bra Measurement Table -->
        <h3 style="font-size: 0.95rem; font-weight: 800; color: #E11D48; margin: 16px 0 8px;">👙 Women's Bra Sizing Chart (Inches)</h3>
        <table class="admin-table" style="font-size: 0.78rem; margin-bottom: 16px;">
          <thead>
            <tr>
              <th>Band Size</th>
              <th>Underbust (Inches)</th>
              <th>Cup Size A (Bust)</th>
              <th>Cup Size B (Bust)</th>
              <th>Cup Size C (Bust)</th>
              <th>Cup Size D (Bust)</th>
            </tr>
          </thead>
          <tbody>
            <tr><td><strong>32</strong></td><td>27" - 29"</td><td>33"</td><td>34"</td><td>35"</td><td>36"</td></tr>
            <tr><td><strong>34</strong></td><td>29" - 31"</td><td>35"</td><td>36"</td><td>37"</td><td>38"</td></tr>
            <tr><td><strong>36</strong></td><td>31" - 33"</td><td>37"</td><td>38"</td><td>39"</td><td>40"</td></tr>
            <tr><td><strong>38</strong></td><td>33" - 35"</td><td>39"</td><td>40"</td><td>41"</td><td>42"</td></tr>
          </tbody>
        </table>

        <!-- Panties & Briefs Chart -->
        <h3 style="font-size: 0.95rem; font-weight: 800; color: #E11D48; margin: 16px 0 8px;">🩲 Women's & Men's Panty / Brief Sizing</h3>
        <table class="admin-table" style="font-size: 0.78rem; margin-bottom: 16px;">
          <thead>
            <tr>
              <th>Size</th>
              <th>Waist (Inches)</th>
              <th>Hip Measurement (Inches)</th>
              <th>Fit Profile</th>
            </tr>
          </thead>
          <tbody>
            <tr><td><strong>XS</strong></td><td>24" - 26"</td><td>34" - 36"</td><td>Petite Snug</td></tr>
            <tr><td><strong>S</strong></td><td>26" - 28"</td><td>36" - 38"</td><td>Slim Sculpt</td></tr>
            <tr><td><strong>M</strong></td><td>28" - 30"</td><td>38" - 40"</td><td>Standard Regular</td></tr>
            <tr><td><strong>L</strong></td><td>30" - 33"</td><td>40" - 43"</td><td>Comfort Relaxed</td></tr>
            <tr><td><strong>XL / XXL</strong></td><td>34" - 38"</td><td>43" - 47"</td><td>Generous Full Coverage</td></tr>
          </tbody>
        </table>

        <!-- Apparel Chart -->
        <h3 style="font-size: 0.95rem; font-weight: 800; color: var(--color-charcoal); margin: 16px 0 8px;">👕 Apparel, Tees & Bandhgalas (Inches)</h3>
        <table class="admin-table" style="font-size: 0.78rem;">
          <thead>
            <tr><th>Size</th><th>Chest (Inches)</th><th>Length</th><th>Shoulder</th></tr>
          </thead>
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
'@

$html = $html.Replace('</main>', $paginationAndModals)

# 3. Replace VEXA_APP JavaScript Controller with Master Paginated & Subcategory Controller
$oldJsStart = 'const VEXA_APP = {'
$newJsCode = @'
const VEXA_APP = {
      products: typeof VEXA_DATABASE !== 'undefined' ? VEXA_DATABASE : [],
      filteredProducts: typeof VEXA_DATABASE !== 'undefined' ? [...VEXA_DATABASE] : [],
      cart: [],
      wishlist: [],
      activeCategory: 'all',
      activeSubCategory: 'all',
      activeSizes: [],
      activeColors: [],
      maxPrice: 25000,
      minRating: 0,
      sortBy: 'recommended',
      appliedCoupon: null,
      currentPdpProduct: null,
      selectedPdpSize: 'M',
      currentPage: 1,
      itemsPerPage: 24,

      init() {
        this.runLiquidSplash();
        this.renderCatalog();
        this.initDealTimer();
        this.initSearch();
        this.loadLocalStorage();
        this.updateBadges();
      },

      // 1. LIQUID WAVE CANVAS ANIMATION (60FPS FLUID WAVES)
      runLiquidSplash() {
        const canvas = document.getElementById('liquidWaveCanvas');
        if (!canvas) return;
        const ctx = canvas.getContext('2d');
        const splashScreen = document.getElementById('splashScreen');
        const progressBar = document.getElementById('splashProgressBar');

        let width = canvas.width = window.innerWidth;
        let height = canvas.height = window.innerHeight;
        let step = 0;
        let progress = 0;

        window.addEventListener('resize', () => {
          width = canvas.width = window.innerWidth;
          height = canvas.height = window.innerHeight;
        });

        function drawWave() {
          ctx.clearRect(0, 0, width, height);

          const grad = ctx.createLinearGradient(0, 0, width, height);
          grad.addColorStop(0, '#FFFFFF');
          grad.addColorStop(0.4, '#FAF7EE');
          grad.addColorStop(0.75, '#F4EED8');
          grad.addColorStop(1, '#EADBBA');

          ctx.fillStyle = grad;
          ctx.beginPath();
          ctx.moveTo(0, height);

          for (let x = 0; x <= width; x += 10) {
            const y = height * 0.58 +
                      Math.sin(x * 0.005 + step) * 28 +
                      Math.cos(x * 0.009 - step * 0.8) * 22;
            ctx.lineTo(x, y);
          }

          ctx.lineTo(width, height);
          ctx.closePath();
          ctx.fill();

          ctx.fillStyle = 'rgba(197, 160, 89, 0.12)';
          ctx.beginPath();
          ctx.moveTo(0, height);
          for (let x = 0; x <= width; x += 15) {
            const y = height * 0.62 +
                      Math.sin(x * 0.007 - step * 1.2) * 32 +
                      Math.cos(x * 0.004 + step) * 18;
            ctx.lineTo(x, y);
          }
          ctx.lineTo(width, height);
          ctx.closePath();
          ctx.fill();

          step += 0.025;

          if (progress < 100) {
            progress += 1.8;
            if (progressBar) progressBar.style.width = Math.min(progress, 100) + '%';
            requestAnimationFrame(drawWave);
          } else {
            setTimeout(() => {
              splashScreen.classList.add('docked');
            }, 300);
          }
        }

        drawWave();
      },

      replaySplash() {
        const splashScreen = document.getElementById('splashScreen');
        splashScreen.classList.remove('docked');
        window.scrollTo({ top: 0, behavior: 'smooth' });
        this.runLiquidSplash();
      },

      scrollToCatalog() {
        document.getElementById('catalogSection').scrollIntoView({ behavior: 'smooth' });
      },

      // 2. CATALOG RENDERING WITH AMAZON-LEVEL FAST PAGINATION
      renderCatalog() {
        const grid = document.getElementById('productsGrid');
        if (!grid) return;

        // Apply filters
        this.filteredProducts = this.products.filter(item => {
          // Category
          if (this.activeCategory !== 'all' && item.category !== this.activeCategory) return false;
          // Subcategory
          if (this.activeSubCategory !== 'all' && item.subCategory !== this.activeSubCategory) return false;
          // Price
          const currentPrice = Math.round(item.basePrice * (100 - item.discountPercent) / 100);
          if (currentPrice > this.maxPrice) return false;
          // Sizes
          if (this.activeSizes.length > 0) {
            const hasSize = this.activeSizes.some(s => item.sizes && item.sizes.includes(s));
            if (!hasSize) return false;
          }
          // Colors
          if (this.activeColors.length > 0) {
            const hasColor = this.activeColors.some(c => item.colors && item.colors.includes(c));
            if (!hasColor) return false;
          }
          // Rating
          if (this.minRating > 0 && item.rating < this.minRating) return false;

          return true;
        });

        // Sorting
        if (this.sortBy === 'price-asc') {
          this.filteredProducts.sort((a, b) => (a.basePrice * (100 - a.discountPercent)) - (b.basePrice * (100 - b.discountPercent)));
        } else if (this.sortBy === 'price-desc') {
          this.filteredProducts.sort((a, b) => (b.basePrice * (100 - b.discountPercent)) - (a.basePrice * (100 - a.discountPercent)));
        } else if (this.sortBy === 'rating') {
          this.filteredProducts.sort((a, b) => b.rating - a.rating);
        }

        const totalFiltered = this.filteredProducts.length;
        document.getElementById('displayedProductsCount').textContent = totalFiltered.toLocaleString('en-IN');

        if (totalFiltered === 0) {
          grid.innerHTML = `
            <div style="grid-column: 1 / -1; text-align: center; padding: 60px 20px; color: var(--color-text-muted);">
              <h3>No clothing pieces match your exact filter criteria.</h3>
              <p style="margin-top: 8px;">Try widening your price range or resetting sizes.</p>
              <button onclick="VEXA_APP.resetFilters()" style="margin-top: 16px; background: var(--color-charcoal); color: #FFF; border: none; padding: 10px 20px; border-radius: var(--radius-full); cursor: pointer;">
                Reset All Filters
              </button>
            </div>
          `;
          document.getElementById('paginationControls').innerHTML = '';
          document.getElementById('loadMoreBtn').style.display = 'none';
          document.getElementById('paginationSummary').textContent = 'Showing 0 pieces';
          return;
        }

        // Slice products for pagination
        const startIndex = 0;
        const endIndex = this.currentPage * this.itemsPerPage;
        const visibleSlice = this.filteredProducts.slice(startIndex, endIndex);

        grid.innerHTML = visibleSlice.map(p => {
          const finalPrice = Math.round(p.basePrice * (100 - p.discountPercent) / 100);
          const isWish = this.wishlist.includes(p.id);

          return `
            <div class="product-card">
              <div class="product-thumb-wrapper" onclick="VEXA_APP.openPdp('${p.id}')">
                <img src="${p.image}" alt="${p.name}" class="product-thumb-img" loading="lazy" />
                <div class="card-badges-stack">
                  <span class="badge-pill ${p.tagColor}">${p.tag}</span>
                </div>
                <button class="card-wishlist-btn ${isWish ? 'wishlisted' : ''}" onclick="event.stopPropagation(); VEXA_APP.toggleWishlist('${p.id}')" title="Save Piece">
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="${isWish ? '#E11D48' : 'none'}" stroke="currentColor" stroke-width="2">
                    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                  </svg>
                </button>
              </div>
              <div class="product-details-body">
                <span class="product-brand-tag">${p.brand}</span>
                <h3 class="product-name" onclick="VEXA_APP.openPdp('${p.id}')">${p.name}</h3>
                
                <div class="product-rating-row">
                  <span class="rating-star-badge">★ ${p.rating}</span>
                  <span class="rating-count">(${p.reviewCount} reviews)</span>
                  <span style="margin-left: auto; font-size: 0.72rem; color: #15803D; font-weight: 600;">⚡ Stock: ${p.stock}</span>
                </div>

                <div class="product-price-row">
                  <span class="current-price">₹${finalPrice.toLocaleString('en-IN')}</span>
                  <span class="original-price">₹${p.basePrice.toLocaleString('en-IN')}</span>
                  <span class="discount-percent">${p.discountPercent}% OFF</span>
                </div>

                <button class="btn-add-cart" onclick="VEXA_APP.addToCart('${p.id}', '${p.sizes ? p.sizes[0] : "M"}')">
                  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"></path>
                    <line x1="3" y1="6" x2="21" y2="6"></line>
                    <path d="M16 10a4 4 0 0 1-8 0"></path>
                  </svg>
                  ADD TO BAG
                </button>
              </div>
            </div>
          `;
        }).join('');

        this.renderPaginationControls(totalFiltered, visibleSlice.length);
      },

      renderPaginationControls(total, visibleCount) {
        const totalPages = Math.ceil(total / this.itemsPerPage);
        const container = document.getElementById('paginationControls');
        const loadMoreBtn = document.getElementById('loadMoreBtn');
        const summary = document.getElementById('paginationSummary');

        summary.textContent = `Showing 1 - ${Math.min(visibleCount, total)} of ${total.toLocaleString('en-IN')} luxury pieces`;

        if (visibleCount >= total) {
          loadMoreBtn.style.display = 'none';
        } else {
          loadMoreBtn.style.display = 'block';
        }

        // Render Page Number Buttons (Amazon style: Prev, 1, 2, 3 ... Next)
        let html = '';
        if (totalPages > 1) {
          html += `<button onclick="VEXA_APP.setPage(${Math.max(1, this.currentPage - 1)})" style="padding: 6px 12px; border: 1px solid var(--border-subtle); background: var(--bg-surface); border-radius: 4px; font-weight: 700; cursor: pointer;">← Prev</button>`;
          
          for (let p = 1; p <= Math.min(6, totalPages); p++) {
            html += `<button onclick="VEXA_APP.setPage(${p})" style="padding: 6px 12px; border: 1px solid ${this.currentPage === p ? 'var(--gold-primary)' : 'var(--border-subtle)'}; background: ${this.currentPage === p ? 'var(--color-charcoal)' : 'var(--bg-surface)'}; color: ${this.currentPage === p ? '#FFF' : 'inherit'}; border-radius: 4px; font-weight: 700; cursor: pointer;">${p}</button>`;
          }

          if (totalPages > 6) {
            html += `<span style="padding: 6px;">...</span>`;
            html += `<button onclick="VEXA_APP.setPage(${totalPages})" style="padding: 6px 12px; border: 1px solid var(--border-subtle); background: var(--bg-surface); border-radius: 4px; font-weight: 700; cursor: pointer;">${totalPages}</button>`;
          }

          html += `<button onclick="VEXA_APP.setPage(${Math.min(totalPages, this.currentPage + 1)})" style="padding: 6px 12px; border: 1px solid var(--border-subtle); background: var(--bg-surface); border-radius: 4px; font-weight: 700; cursor: pointer;">Next →</button>`;
        }

        container.innerHTML = html;
      },

      setPage(page) {
        this.currentPage = page;
        this.renderCatalog();
        document.getElementById('catalogSection').scrollIntoView({ behavior: 'smooth' });
      },

      loadMoreItems() {
        this.currentPage += 1;
        this.renderCatalog();
      },

      filterCategory(cat, btn) {
        this.activeCategory = cat;
        this.activeSubCategory = 'all';
        this.currentPage = 1;

        if (btn) {
          document.querySelectorAll('#categoryPills .category-pill').forEach(b => b.classList.remove('active'));
          btn.classList.add('active');
        }

        // Show/hide Lingerie Subcategory Pills
        const subPills = document.getElementById('lingerieSubPills');
        if (cat === 'lingerie') {
          subPills.style.display = 'flex';
        } else {
          subPills.style.display = 'none';
        }

        this.renderCatalog();
      },

      filterSubCategory(sub, btn) {
        this.activeSubCategory = sub;
        this.currentPage = 1;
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
        this.renderCatalog();
      },

      handlePriceSlider(val) {
        this.maxPrice = parseInt(val, 10);
        document.getElementById('priceSliderLabel').textContent = `Up to ₹${this.maxPrice.toLocaleString('en-IN')}`;
        this.currentPage = 1;
        this.renderCatalog();
      },

      toggleRatingCheck(checked) {
        this.minRating = checked ? 4.5 : 0;
        this.currentPage = 1;
        this.renderCatalog();
      },

      handleSortChange(val) {
        this.sortBy = val;
        this.currentPage = 1;
        this.renderCatalog();
      },

      resetFilters() {
        this.activeCategory = 'all';
        this.activeSubCategory = 'all';
        this.activeSizes = [];
        this.activeColors = [];
        this.maxPrice = 25000;
        this.minRating = 0;
        this.currentPage = 1;
        document.getElementById('priceSlider').value = 15000;
        document.getElementById('priceSliderLabel').textContent = 'Up to ₹15,000';
        document.getElementById('ratingCheck').checked = false;
        document.getElementById('lingerieSubPills').style.display = 'none';
        document.querySelectorAll('.size-btn, .color-swatch-btn').forEach(b => b.classList.remove('active'));
        document.querySelectorAll('#categoryPills .category-pill').forEach((b, i) => i === 0 ? b.classList.add('active') : b.classList.remove('active'));
        this.renderCatalog();
      },

      // 3. SMART SEARCH
      initSearch() {
        const input = document.getElementById('searchInput');
        const dropdown = document.getElementById('searchSuggestions');

        input.addEventListener('input', (e) => {
          const q = e.target.value.toLowerCase().trim();
          if (!q) {
            dropdown.classList.remove('open');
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
                <div class="suggestion-item" onclick="VEXA_APP.openPdp('${m.id}')">
                  <img src="${m.image}" class="suggestion-thumb" />
                  <div>
                    <div style="font-weight: 700; font-size: 0.88rem; color: var(--color-charcoal);">${m.name}</div>
                    <div style="font-size: 0.74rem; color: var(--gold-primary); font-weight: 600;">₹${p.toLocaleString('en-IN')} • ${m.categoryName}</div>
                  </div>
                </div>
              `;
            }).join('');
            dropdown.classList.add('open');
          } else {
            dropdown.innerHTML = `<div style="padding: 16px; font-size: 0.82rem; color: var(--color-text-muted);">No clothing items found matching "${q}"</div>`;
            dropdown.classList.add('open');
          }
        });

        document.addEventListener('click', (e) => {
          if (!e.target.closest('.header-search-wrapper')) {
            dropdown.classList.remove('open');
          }
        });
      },

      // 4. SHOPPING CART ENGINE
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
        this.showToast(`Added "${p.name}" (${size}) to Shopping Bag`);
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
          list.innerHTML = `
            <div class="cart-empty-state">
              <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="#A0AEC0" stroke-width="1.5" style="margin-bottom: 12px;">
                <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"></path>
                <line x1="3" y1="6" x2="21" y2="6"></line>
                <path d="M16 10a4 4 0 0 1-8 0"></path>
              </svg>
              <p>Your shopping bag is currently empty.</p>
            </div>
          `;
          subtotalEl.textContent = '₹0';
          totalEl.textContent = '₹0';
          shippingFill.style.width = '0%';
          shippingMsg.textContent = 'Add ₹1,999 for Complimentary Jaipur Express Shipping';
          return;
        }

        let rawSubtotal = this.cart.reduce((sum, i) => sum + (i.unitPrice * i.quantity), 0);

        list.innerHTML = this.cart.map(item => `
          <div class="cart-item-row">
            <img src="${item.image}" alt="${item.name}" class="cart-item-img" />
            <div class="cart-item-info">
              <div class="cart-item-title">${item.name}</div>
              <div class="cart-item-variant">Size: <strong>${item.size}</strong> • Authentic Quality</div>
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
          if (this.appliedCoupon.type === 'PERCENT') {
            discount = Math.round((rawSubtotal * this.appliedCoupon.val) / 100);
          } else {
            discount = this.appliedCoupon.val;
          }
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

        if (isFreeShipping) {
          shippingMsg.innerHTML = '🎉 <strong>Complimentary Express Delivery Unlocked!</strong>';
        } else {
          const diff = 1999 - discountedSubtotal;
          shippingMsg.innerHTML = `Add <strong>₹${diff.toLocaleString('en-IN')}</strong> more for Complimentary Delivery`;
        }
      },

      applyCoupon() {
        const code = document.getElementById('couponInput').value.toUpperCase().trim();
        if (code === 'VEXA10') {
          this.appliedCoupon = { code: 'VEXA10', type: 'PERCENT', val: 10 };
          this.showToast('Privilege Code VEXA10 applied! (10% OFF)');
        } else if (code === 'INNERWEAR20') {
          this.appliedCoupon = { code: 'INNERWEAR20', type: 'PERCENT', val: 20 };
          this.showToast('Innerwear Privilege INNERWEAR20 applied! (20% OFF)');
        } else if (code === 'JAIPURGOLD') {
          this.appliedCoupon = { code: 'JAIPURGOLD', type: 'FLAT', val: 500 };
          this.showToast('Jaipur Gold Coupon applied! (Flat ₹500 OFF)');
        } else if (code === 'FESTIVE25') {
          this.appliedCoupon = { code: 'FESTIVE25', type: 'PERCENT', val: 25 };
          this.showToast('Royal Festive Drop applied! (25% OFF)');
        } else {
          this.showToast('Invalid promo code. Try VEXA10 or INNERWEAR20');
          return;
        }
        this.renderCartDrawer();
      },

      // 5. PRODUCT DETAIL MODAL (PDP)
      openPdp(productId) {
        const p = this.products.find(item => item.id === productId);
        if (!p) return;
        this.currentPdpProduct = p;
        this.selectedPdpSize = p.sizes ? p.sizes[0] : 'M';

        document.getElementById('pdpMainImg').src = p.image;
        document.getElementById('pdpTitle').textContent = p.name;
        document.getElementById('pdpBrand').textContent = `${p.brand.toUpperCase()} • JAIPUR ATELIER`;
        
        const finalPrice = Math.round(p.basePrice * (100 - p.discountPercent) / 100);
        document.getElementById('pdpPrice').textContent = `₹${finalPrice.toLocaleString('en-IN')}`;
        document.getElementById('pdpOriginalPrice').textContent = `₹${p.basePrice.toLocaleString('en-IN')}`;
        document.getElementById('pdpDiscount').textContent = `${p.discountPercent}% OFF`;
        document.getElementById('pdpDescription').textContent = p.description;
        document.getElementById('pdpStockAlert').textContent = `⚡ Only ${p.stock} pieces left in Jaipur stock`;

        const thumbs = document.getElementById('pdpThumbnails');
        thumbs.innerHTML = (p.thumbnails || [p.image]).map((img, idx) => `
          <img src="${img}" class="pdp-thumb ${idx === 0 ? 'active' : ''}" onclick="VEXA_APP.switchPdpImage('${img}', this)" />
        `).join('');

        const sizeContainer = document.getElementById('pdpSizeButtons');
        sizeContainer.innerHTML = (p.sizes || ['M']).map((s, idx) => `
          <button class="size-btn ${idx === 0 ? 'active' : ''}" onclick="VEXA_APP.selectPdpSize('${s}', this)">${s}</button>
        `).join('');

        document.getElementById('pdpPincodeResult').innerHTML = '';
        document.getElementById('pdpModalOverlay').classList.add('open');
      },

      switchPdpImage(src, el) {
        document.getElementById('pdpMainImg').src = src;
        document.querySelectorAll('.pdp-thumb').forEach(t => t.classList.remove('active'));
        el.classList.add('active');
      },

      selectPdpSize(size, el) {
        this.selectedPdpSize = size;
        document.querySelectorAll('#pdpSizeButtons .size-btn').forEach(b => b.classList.remove('active'));
        el.classList.add('active');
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

        if (pin.startsWith('302')) {
          res.innerHTML = '<span style="color: #15803D;">✓ Jaipur Express Serviceable: Delivery Tomorrow by 7 PM! (Free COD Available)</span>';
        } else {
          res.innerHTML = '<span style="color: #15803D;">✓ Serviceable: Estimated Delivery within 2-3 Days via Bluedart Express Air.</span>';
        }
      },

      addCurrentPdpToCart() {
        if (!this.currentPdpProduct) return;
        this.addToCart(this.currentPdpProduct.id, this.selectedPdpSize);
        this.closePdpModal();
      },

      addBundleToCart() {
        this.addToCart(this.currentPdpProduct ? this.currentPdpProduct.id : 'vexa-bra-001', '34B');
        this.addToCart('vexa-pnt-001', 'M');
        this.closePdpModal();
        this.showToast('Complete Matching Lingerie Set Added (₹500 Privilege applied)');
      },

      closePdpModal() {
        document.getElementById('pdpModalOverlay').classList.remove('open');
      },

      // 6. MULTI-STEP CHECKOUT
      openCheckoutModal() {
        if (this.cart.length === 0) {
          this.showToast('Please add items to your shopping bag before checking out.');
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
        document.getElementById('placedOrderId').textContent = orderId;
        this.cart = [];
        this.appliedCoupon = null;
        this.saveLocalStorage();
        this.updateBadges();
        this.nextCheckoutStep(3);
        this.showToast(`Order ${orderId} Confirmed!`);
      },

      closeCheckoutModal() {
        document.getElementById('checkoutModalOverlay').classList.remove('open');
      },

      // 7. ADMIN DASHBOARD MODAL WITH INSTANT 1,100 PRODUCT SEARCH
      openAdminModal() {
        const overlay = document.getElementById('adminModalOverlay');
        this.renderAdminInventoryTable();
        overlay.classList.add('open');
      },

      renderAdminInventoryTable(filterQuery = '') {
        const tbody = document.getElementById('adminInventoryTable');
        const q = filterQuery.toLowerCase().trim();

        const filtered = q
          ? this.products.filter(p => p.name.toLowerCase().includes(q) || p.id.toLowerCase().includes(q) || p.categoryName.toLowerCase().includes(q))
          : this.products.slice(0, 40); // show first 40 for speed, searchable for all

        tbody.innerHTML = filtered.map(p => {
          const price = Math.round(p.basePrice * (100 - p.discountPercent) / 100);
          return `
            <tr>
              <td><img src="${p.image}" style="width: 40px; height: 50px; object-fit: cover; border-radius: 4px;" /></td>
              <td><strong>${p.name}</strong><br /><span style="font-size: 0.68rem; color: #718096;">${p.id}</span></td>
              <td>${p.categoryName}</td>
              <td>₹${price.toLocaleString('en-IN')}</td>
              <td><strong>${p.stock} units</strong></td>
              <td><span style="color: ${p.stock < 5 ? '#DC2626' : '#15803D'}; font-weight: 700;">${p.stock < 5 ? 'LOW STOCK' : 'IN STOCK'}</span></td>
              <td>
                <button onclick="VEXA_APP.editStock('${p.id}')" style="background: #F1F1F3; border: 1px solid #CBD5E1; padding: 4px 10px; border-radius: 4px; font-size: 0.72rem; cursor: pointer;">
                  + Add Stock
                </button>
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
        const add = prompt(`Add stock for "${p.name}":`, "10");
        if (add && !isNaN(add)) {
          p.stock += parseInt(add, 10);
          this.renderAdminInventoryTable();
          this.renderCatalog();
          this.showToast(`Stock updated for "${p.name}"`);
        }
      },

      addNewProductPrompt() {
        const name = prompt("Enter Clothing or Innerwear Item Name:", "Silk Lace Bralette & French Brief Set");
        if (!name) return;
        const price = prompt("Enter Base Price in INR (e.g. 2999):", "2999");
        if (!price || isNaN(price)) return;

        const newId = `vexa-${Date.now().toString().slice(-4)}`;
        this.products.unshift({
          id: newId,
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
          description: "Exclusive Jaipur Atelier handcrafted intimates piece."
        });

        this.renderAdminInventoryTable();
        this.renderCatalog();
        this.showToast(`Added new piece "${name}" to Collection!`);
      },

      closeAdminModal() {
        document.getElementById('adminModalOverlay').classList.remove('open');
      },

      // 8. WISHLIST & ORDERS MODALS
      toggleWishlist(productId) {
        if (this.wishlist.includes(productId)) {
          this.wishlist = this.wishlist.filter(id => id !== productId);
          this.showToast('Removed from saved wishlist');
        } else {
          this.wishlist.push(productId);
          this.showToast('Saved to your private Wishlist ❤️');
        }
        this.saveLocalStorage();
        this.updateBadges();
        this.renderCatalog();
      },

      openWishlistModal() {
        if (this.wishlist.length === 0) {
          this.showToast('Your wishlist is empty. Tap the heart on any piece to save it!');
          return;
        }
        this.activeCategory = 'all';
        this.filteredProducts = this.products.filter(p => this.wishlist.includes(p.id));
        this.currentPage = 1;
        this.renderCatalog();
        this.scrollToCatalog();
        this.showToast(`Showing your ${this.wishlist.length} saved wishlist pieces!`);
      },

      openOrdersModal() {
        this.nextCheckoutStep(3);
        document.getElementById('placedOrderId').textContent = "VEXA-2026-90412";
        document.getElementById('checkoutModalOverlay').classList.add('open');
      },

      // 9. DEAL TIMER & TOAST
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
        setTimeout(() => toast.classList.remove('show'), 2800);
      },

      updateBadges() {
        const cartCount = this.cart.reduce((sum, i) => sum + i.quantity, 0);
        document.getElementById('cartBadge').textContent = cartCount;
        document.getElementById('wishlistBadge').textContent = this.wishlist.length;
      },

      saveLocalStorage() {
        try {
          localStorage.setItem('vexa_cart', JSON.stringify(this.cart));
          localStorage.setItem('vexa_wishlist', JSON.stringify(this.wishlist));
        } catch(e) {}
      },

      loadLocalStorage() {
        try {
          const c = localStorage.getItem('vexa_cart');
          const w = localStorage.getItem('vexa_wishlist');
          if (c) this.cart = JSON.parse(c);
          if (w) this.wishlist = JSON.parse(w);
        } catch(e) {}
      }
    };
'@

# Update PDP size guide click to open modal
$html = $html.Replace("onclick=`"alert('VEXA SIZE GUIDE (Inches)\nS: Chest 38, Length 28\nM: Chest 40, Length 29\nL: Chest 42, Length 30\nXL: Chest 44, Length 31')`"", "onclick=`"VEXA_APP.openSizeGuideModal()`"")

# Update Admin Modal to have search bar
$oldAdminHeader = '<h3 style="font-size: 1.05rem; font-weight: 800; margin-bottom: 12px;">Live Atelier Inventory</h3>'
$newAdminHeader = @'
      <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 12px; gap: 12px; flex-wrap: wrap;">
        <h3 style="font-size: 1.05rem; font-weight: 800;">Live Atelier Inventory (1,100 SKUs)</h3>
        <input type="text" placeholder="Search 1,100 products by name or SKU..." oninput="VEXA_APP.searchAdminTable(this.value)" style="padding: 7px 14px; border: 1px solid var(--border-subtle); border-radius: 99px; font-size: 0.8rem; width: 320px;" />
      </div>
'@
$html = $html.Replace($oldAdminHeader, $newAdminHeader)

# Replace the Controller logic
$regexJs = 'const VEXA_APP = \{[\s\S]*?saveLocalStorage[\s\S]*?\};'
$html = [System.Text.RegularExpressions.Regex]::Replace($html, $regexJs, $newJsCode)

$html | Out-File -FilePath $htmlPath -Encoding utf8

Write-Host "Successfully patched index.html with full pagination, lingerie & innerwear!" -ForegroundColor Green
