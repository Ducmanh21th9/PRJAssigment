<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>
<%-- Sử dụng JavaBean cho formatting --%>
<jsp:useBean id="formatUtils" class="bean.FormatUtils" scope="page"/>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Sản phẩm - Nông Sản Việt</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body {
      font-family: 'Inter', system-ui, -apple-system, sans-serif;
      background: #f6f7fb;
      margin: 0;
    }
    .wrap {
      max-width: 1400px;
      margin: 22px auto;
      padding: 0 16px;
    }
    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 20px;
    }
    .header h2 {
      font-size: 28px;
      color: #2c5f2d;
    }
    .header a {
      color: #2c5f2d;
      text-decoration: none;
      font-weight: 600;
      display: flex;
      align-items: center;
      gap: 6px;
    }
    .flash {
      background: #eaf7ea;
      border: 1px solid #cfe9cf;
      color: #1a5e1a;
      padding: 14px 16px;
      border-radius: 12px;
      margin-bottom: 20px;
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .main-layout {
      display: grid;
      grid-template-columns: 280px 1fr;
      gap: 24px;
      align-items: start;
    }
    .filter-sidebar {
      background: white;
      border-radius: 14px;
      padding: 20px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.08);
      position: sticky;
      top: 20px;
    }
    .filter-sidebar h3 {
      font-size: 18px;
      color: #2c5f2d;
      margin-bottom: 16px;
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .filter-group {
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #f0f0f0;
    }
    .filter-group:last-child {
      border-bottom: none;
      margin-bottom: 0;
      padding-bottom: 0;
    }
    .filter-group label {
      display: block;
      font-weight: 600;
      font-size: 14px;
      color: #333;
      margin-bottom: 10px;
    }
    .filter-group select {
      width: 100%;
      padding: 10px 12px;
      border: 2px solid #e5e7eb;
      border-radius: 8px;
      font-size: 14px;
      font-family: inherit;
      cursor: pointer;
      transition: all 0.3s;
    }
    .filter-group select:focus {
      outline: none;
      border-color: #2c5f2d;
    }
    .filter-group .price-inputs {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 8px;
    }
    .filter-group input[type="number"] {
      width: 100%;
      padding: 10px 12px;
      border: 2px solid #e5e7eb;
      border-radius: 8px;
      font-size: 13px;
      font-family: inherit;
    }
    .filter-group input[type="number"]:focus {
      outline: none;
      border-color: #2c5f2d;
    }
    .btn-filter {
      width: 100%;
      padding: 12px;
      background: linear-gradient(135deg, #2c5f2d 0%, #1a3d1b 100%);
      color: white;
      border: none;
      border-radius: 10px;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.3s;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      margin-top: 16px;
    }
    .btn-filter:hover {
      transform: translateY(-2px);
      box-shadow: 0 6px 16px rgba(44, 95, 45, 0.3);
    }
    .btn-reset {
      width: 100%;
      padding: 10px;
      background: white;
      color: #666;
      border: 2px solid #e5e7eb;
      border-radius: 10px;
      font-weight: 600;
      cursor: pointer;
      margin-top: 8px;
      transition: all 0.3s;
    }
    .btn-reset:hover {
      border-color: #2c5f2d;
      color: #2c5f2d;
    }
    .products-section {
      min-height: 400px;
    }
    .products-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 16px;
    }
    .products-count {
      color: #666;
      font-size: 14px;
    }
    .sort-select {
      padding: 8px 12px;
      border: 2px solid #e5e7eb;
      border-radius: 8px;
      font-size: 14px;
      cursor: pointer;
    }
    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
      gap: 20px;
    }
    .card {
      background: white;
      border: 1px solid #eee;
      border-radius: 14px;
      overflow: hidden;
      box-shadow: 0 4px 12px rgba(0,0,0,0.06);
      display: flex;
      flex-direction: column;
      transition: all 0.3s;
    }
    .card:hover {
      transform: translateY(-4px);
      box-shadow: 0 8px 24px rgba(0,0,0,0.12);
    }
    .img {
      height: 180px;
      background: #e9ecef;
      overflow: hidden;
    }
    .img img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      display: block;
      transition: transform 0.3s;
    }
    .card:hover .img img {
      transform: scale(1.05);
    }
    .info {
      padding: 16px;
      display: flex;
      flex-direction: column;
      gap: 10px;
      flex: 1;
    }
    .tag {
      display: inline-block;
      padding: 4px 10px;
      border-radius: 999px;
      font-size: 11px;
      background: #eef6ee;
      color: #2c5f2d;
      width: max-content;
      font-weight: 600;
    }
    .name {
      margin: 0;
      font-size: 16px;
      font-weight: 600;
      line-height: 1.3;
      min-height: 42px;
      color: #333;
    }
    .meta {
      margin: 0;
      color: #666;
      line-height: 1.5;
      font-size: 13px;
    }
    .price {
      margin-top: auto;
      font-weight: 800;
      color: #2c5f2d;
      font-size: 20px;
    }
    .add-form {
      margin-top: 12px;
      display: flex;
      gap: 8px;
      align-items: center;
    }
    .add-form input {
      width: 80px;
      padding: 8px;
      border: 2px solid #e5e7eb;
      border-radius: 8px;
      font-size: 14px;
      text-align: center;
    }
    .add-form button {
      flex: 1;
      padding: 8px 12px;
      background: #2c5f2d;
      color: white;
      border: none;
      border-radius: 8px;
      font-weight: 600;
      font-size: 13px;
      cursor: pointer;
      transition: all 0.3s;
    }
    .add-form button:hover {
      background: #1a3d1b;
    }
    .empty-state {
      text-align: center;
      padding: 60px 20px;
      color: #999;
    }
    .empty-state i {
      font-size: 64px;
      margin-bottom: 16px;
      opacity: 0.3;
    }
    @media (max-width: 1024px) {
      .main-layout {
        grid-template-columns: 1fr;
      }
      .filter-sidebar {
        position: static;
      }
    }
    @media (max-width: 768px) {
      .grid {
        grid-template-columns: repeat(2, 1fr);
      }
    }
    @media (max-width: 480px) {
      .grid {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>
  <div class="wrap">
    <div class="header">
      <div>
        <h2><i class="fas fa-leaf"></i> Sản phẩm nông sản</h2>
      </div>
      <a href="<%=request.getContextPath()%>/home">
        <i class="fas fa-arrow-left"></i> Về trang chủ
      </a>
    </div>

    <%
      String flash = (String) session.getAttribute("FLASH_SUCCESS");
      if (flash != null) {
        session.removeAttribute("FLASH_SUCCESS");
    %>
      <div class="flash">
        <i class="fas fa-check-circle"></i>
        <span><b><%=flash%></b></span>
        <a href="<%=request.getContextPath()%>/cart" style="margin-left: auto; color: #2c5f2d; font-weight: 700;">
          Xem giỏ hàng <i class="fas fa-arrow-right"></i>
        </a>
      </div>
    <%
      }
    %>

    <div class="main-layout">
      <div class="filter-sidebar">
        <h3><i class="fas fa-filter"></i> Bộ lọc</h3>
        
        <div class="filter-group">
          <label><i class="fas fa-map-marked-alt"></i> Vùng miền</label>
          <select id="filterRegion">
            <option value="">Tất cả vùng</option>
            <option value="mien-bac">Miền Bắc</option>
            <option value="mien-trung">Miền Trung</option>
            <option value="mien-nam">Miền Nam</option>
            <option value="mien-tay">Miền Tây</option>
          </select>
        </div>

        <div class="filter-group">
          <label><i class="fas fa-tag"></i> Loại sản phẩm</label>
          <select id="filterCategory">
            <option value="">Tất cả loại</option>
            <option value="trai-cay">Trái cây</option>
            <option value="rau-cu">Rau củ</option>
            <option value="hat-ngu-coc">Hạt ngũ cốc</option>
          </select>
        </div>

        <div class="filter-group">
          <label><i class="fas fa-dollar-sign"></i> Khoảng giá (₫/kg)</label>
          <div class="price-inputs">
            <input type="number" id="priceMin" placeholder="Từ" min="0" step="1000">
            <input type="number" id="priceMax" placeholder="Đến" min="0" step="1000">
          </div>
        </div>

        <button class="btn-filter" onclick="applyFilters()">
          <i class="fas fa-check"></i> Áp dụng
        </button>
        <button class="btn-reset" onclick="resetFilters()">
          <i class="fas fa-redo"></i> Đặt lại
        </button>
      </div>

      <div class="products-section">
        <div class="products-header">
          <div class="products-count">
            Hiển thị <b id="productCount">0</b> sản phẩm
          </div>
          <select class="sort-select" id="sortSelect" onchange="sortProducts()">
            <option value="default">Mặc định</option>
            <option value="price-asc">Giá: Thấp đến cao</option>
            <option value="price-desc">Giá: Cao đến thấp</option>
            <option value="name-asc">Tên: A-Z</option>
            <option value="name-desc">Tên: Z-A</option>
          </select>
        </div>

        <%
          List<Product> products = (List<Product>) request.getAttribute("products");
          if (products == null || products.isEmpty()) {
        %>
          <div class="empty-state">
            <i class="fas fa-box-open"></i>
            <p>Chưa có sản phẩm nào</p>
          </div>
        <%
          } else {
        %>
          <div class="grid" id="productsGrid">
            <%
              for (Product p : products) {
            %>
              <div class="card" 
                   data-name="<%=p.getName().toLowerCase()%>" 
                   data-price="<%=p.getPrice()%>"
                   data-category="<%=p.getCategory() != null ? p.getCategory().toLowerCase() : ""%>">
                <div class="img">
                  <img src="<%= (p.getImageUrl()==null || p.getImageUrl().isBlank())
                                  ? (request.getContextPath()+"/images/products/default.jpg")
                                  : p.getImageUrl() %>"
                       alt="<%=p.getName()%>">
                </div>

                <div class="info">
                  <span class="tag">NÔNG SẢN</span>
                  <h3 class="name"><%=p.getName()%></h3>

                  <p class="meta">
                    <i class="fas fa-calendar"></i> Thu hoạch: <b><%=p.getFormattedHarvestDate()%></b><br/>
                    <i class="fas fa-box"></i> Tồn kho: <b><%=p.getFormattedQuantityKg()%></b>
                  </p>

                  <div class="price"><%=p.getFormattedPricePerKg()%></div>

                  <form method="post" action="<%=request.getContextPath()%>/cart" class="add-form">
                    <input type="hidden" name="action" value="add"/>
                    <input type="hidden" name="productId" value="<%=p.getId()%>"/>
                    <input type="number" name="quantityKg" value="1" min="0.1" step="0.1" required />
                    <button type="submit">
                      <i class="fas fa-cart-plus"></i> Thêm
                    </button>
                  </form>
                </div>
              </div>
            <%
              }
            %>
          </div>
        <%
          }
        %>
      </div>
    </div>
  </div>

  <script>
    let allCards = [];
    
    window.addEventListener('DOMContentLoaded', function() {
      allCards = Array.from(document.querySelectorAll('.card'));
      updateProductCount();
    });

    function applyFilters() {
      const region = document.getElementById('filterRegion').value.toLowerCase();
      const category = document.getElementById('filterCategory').value.toLowerCase();
      const priceMin = parseFloat(document.getElementById('priceMin').value) || 0;
      const priceMax = parseFloat(document.getElementById('priceMax').value) || Infinity;

      allCards.forEach(card => {
        const name = card.dataset.name;
        const price = parseFloat(card.dataset.price);
        const cardCategory = card.dataset.category;

        let showCard = true;

        // Filter by region (based on product name keywords)
        if (region) {
          const regionKeywords = {
            'mien-bac': ['táo', 'lê', 'đào', 'mận', 'nhãn', 'vải'],
            'mien-trung': ['thanh long', 'chôm chôm', 'măng cụt'],
            'mien-nam': ['xoài', 'dừa', 'sầu riêng', 'mít', 'bưởi'],
            'mien-tay': ['cam', 'quýt', 'bưởi', 'dưa hấu']
          };
          
          const keywords = regionKeywords[region] || [];
          const matchesRegion = keywords.some(keyword => name.includes(keyword));
          if (!matchesRegion) showCard = false;
        }

        // Filter by category
        if (category && cardCategory && !cardCategory.includes(category)) {
          showCard = false;
        }

        // Filter by price
        if (price < priceMin || price > priceMax) {
          showCard = false;
        }

        card.style.display = showCard ? 'flex' : 'none';
      });

      updateProductCount();
    }

    function resetFilters() {
      document.getElementById('filterRegion').value = '';
      document.getElementById('filterCategory').value = '';
      document.getElementById('priceMin').value = '';
      document.getElementById('priceMax').value = '';
      document.getElementById('sortSelect').value = 'default';
      
      allCards.forEach(card => {
        card.style.display = 'flex';
      });
      
      updateProductCount();
    }

    function sortProducts() {
      const sortValue = document.getElementById('sortSelect').value;
      const grid = document.getElementById('productsGrid');
      const visibleCards = allCards.filter(card => card.style.display !== 'none');

      visibleCards.sort((a, b) => {
        switch(sortValue) {
          case 'price-asc':
            return parseFloat(a.dataset.price) - parseFloat(b.dataset.price);
          case 'price-desc':
            return parseFloat(b.dataset.price) - parseFloat(a.dataset.price);
          case 'name-asc':
            return a.dataset.name.localeCompare(b.dataset.name, 'vi');
          case 'name-desc':
            return b.dataset.name.localeCompare(a.dataset.name, 'vi');
          default:
            return 0;
        }
      });

      visibleCards.forEach(card => grid.appendChild(card));
    }

    function updateProductCount() {
      const visibleCount = allCards.filter(card => card.style.display !== 'none').length;
      document.getElementById('productCount').textContent = visibleCount;
    }
  </script>
</body>
</html>