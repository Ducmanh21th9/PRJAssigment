package controller.admin;

import dao.ProductDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Product;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.List;

public class AdminProductsServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String editId = req.getParameter("editId");
        if (editId != null && !editId.isBlank()) {
            try {
                int id = Integer.parseInt(editId);
                Product p = productDAO.getById(id);
                req.setAttribute("editProduct", p);
            } catch (NumberFormatException ignored) {
            }
        }

        List<Product> products = productDAO.getAllProducts();
        req.setAttribute("products", products);
        req.getRequestDispatcher("/admin/products.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        String ctx = req.getContextPath();

        try {
            if ("delete".equalsIgnoreCase(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                productDAO.delete(id);
                req.getSession().setAttribute("ADMIN_FLASH", "Đã xóa sản phẩm #" + id);
            } else {
                String name = req.getParameter("name");
                double price = Double.parseDouble(req.getParameter("price"));
                double quantity = Double.parseDouble(req.getParameter("quantityKg"));
                String harvestStr = req.getParameter("harvestDate");

                LocalDate harvestDate = null;
                if (harvestStr != null && !harvestStr.isBlank()) {
                    try {
                        harvestDate = LocalDate.parse(harvestStr);
                    } catch (DateTimeParseException e) {
                        // giữ null nếu format sai, form sẽ hiển thị lại
                    }
                }

                Product p = new Product();
                p.setName(name);
                p.setPrice(price);
                p.setQuantityKg(quantity);
                p.setHarvestDate(harvestDate);

                if ("update".equalsIgnoreCase(action)) {
                    int id = Integer.parseInt(req.getParameter("id"));
                    p.setId(id);
                    productDAO.update(p);
                    req.getSession().setAttribute("ADMIN_FLASH", "Đã cập nhật sản phẩm #" + id);
                } else {
                    productDAO.insert(p);
                    req.getSession().setAttribute("ADMIN_FLASH", "Đã thêm sản phẩm mới");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("ADMIN_FLASH_ERROR", "Lỗi khi lưu sản phẩm: " + e.getMessage());
        }

        resp.sendRedirect(ctx + "/admin/products");
    }
}

