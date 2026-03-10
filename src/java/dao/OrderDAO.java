package dao;

import model.cart.Cart;
import model.cart.CartItem;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public int createOrderAndDecreaseStock(
            Integer userId,
            String customerName,
            String phone,
            String address,
            String pickupStore,
            String shippingMethod,   // DELIVERY | PICKUP
            String paymentMethod,    // COD | BANK | MOMO | ZALOPAY | CARD
            String couponCode,
            double subtotal,
            double discountAmount,
            double shippingFee,
            double total,
            Cart cart
    ) throws Exception {

        String insertOrder = """
            INSERT INTO dbo.Orders(UserID, CustomerName, Phone, Address, PickupStore, ShippingMethod, PaymentMethod,
                                   CouponCode, Subtotal, DiscountAmount, ShippingFee, Total, Status)
            VALUES(?,?,?,?,?,?,?,?,?,?,?,?, 'PENDING')
        """;

        String insertItem = """
            INSERT INTO dbo.OrderItems(OrderID, ProductID, ProductName, UnitPrice, QuantityKg, LineTotal)
            VALUES(?,?,?,?,?,?)
        """;

        try (Connection con = DBUtil.getConnection()) {
            con.setAutoCommit(false);

            try {
                // 1) Insert Orders
                int orderId;
                try (PreparedStatement ps = con.prepareStatement(insertOrder, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setObject(1, userId);
                    ps.setString(2, customerName);
                    ps.setString(3, phone);
                    ps.setString(4, address);
                    ps.setString(5, pickupStore);
                    ps.setString(6, shippingMethod);
                    ps.setString(7, paymentMethod);
                    ps.setString(8, couponCode);
                    ps.setDouble(9, subtotal);
                    ps.setDouble(10, discountAmount);
                    ps.setDouble(11, shippingFee);
                    ps.setDouble(12, total);

                    ps.executeUpdate();
                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        keys.next();
                        orderId = keys.getInt(1);
                    }
                }

                // 2) Check & Decrease stock + Insert OrderItems
                ProductDAO productDAO = new ProductDAO();

                for (CartItem ci : cart.getItems()) {
                    int pid = ci.getProduct().getId();
                    double qty = ci.getQuantityKg();

                    boolean ok = productDAO.decreaseStock(con, pid, qty);
                    if (!ok) {
                        throw new RuntimeException("Không đủ tồn kho cho sản phẩm: " + ci.getProduct().getName());
                    }

                    try (PreparedStatement ps = con.prepareStatement(insertItem)) {
                        ps.setInt(1, orderId);
                        ps.setInt(2, pid);
                        ps.setString(3, ci.getProduct().getName());
                        ps.setDouble(4, ci.getProduct().getPrice());
                        ps.setDouble(5, qty);
                        ps.setDouble(6, ci.getLineTotal());
                        ps.executeUpdate();
                    }
                }

                con.commit();
                return orderId;

            } catch (Exception ex) {
                con.rollback();
                throw ex;
            } finally {
                con.setAutoCommit(true);
            }
        }
    }

    public static class OrderSummary {
        private int orderId;
        private String customerName;
        private String phone;
        private double total;
        private String status;
        private Integer userId;

        public int getOrderId() { return orderId; }
        public void setOrderId(int orderId) { this.orderId = orderId; }

        public String getCustomerName() { return customerName; }
        public void setCustomerName(String customerName) { this.customerName = customerName; }

        public String getPhone() { return phone; }
        public void setPhone(String phone) { this.phone = phone; }

        public double getTotal() { return total; }
        public void setTotal(double total) { this.total = total; }

        public String getStatus() { return status; }
        public void setStatus(String status) { this.status = status; }

        public Integer getUserId() { return userId; }
        public void setUserId(Integer userId) { this.userId = userId; }
    }

    public java.util.List<OrderSummary> getAllOrders() {
        String sql = """
            SELECT OrderID, CustomerName, Phone, Total, Status, UserID
            FROM dbo.Orders
            ORDER BY OrderID DESC
        """;

        java.util.List<OrderSummary> list = new java.util.ArrayList<>();

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                OrderSummary o = new OrderSummary();
                o.setOrderId(rs.getInt("OrderID"));
                Object uid = rs.getObject("UserID");
                o.setUserId(uid == null ? null : ((Number) uid).intValue());
                o.setCustomerName(rs.getString("CustomerName"));
                o.setPhone(rs.getString("Phone"));
                o.setTotal(rs.getDouble("Total"));
                o.setStatus(rs.getString("Status"));
                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /** Lấy các đơn hàng theo UserID (dùng cho trang \"Đơn hàng của tôi\"). */
    public java.util.List<OrderSummary> getOrdersByUserId(int userId) {
        String sql = """
                SELECT OrderID, CustomerName, Phone, Total, Status, UserID
                FROM dbo.Orders
                WHERE UserID = ?
                ORDER BY OrderID DESC
                """;

        java.util.List<OrderSummary> list = new java.util.ArrayList<>();

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderSummary o = new OrderSummary();
                    o.setOrderId(rs.getInt("OrderID"));
                    Object uid = rs.getObject("UserID");
                    o.setUserId(uid == null ? null : ((Number) uid).intValue());
                    o.setCustomerName(rs.getString("CustomerName"));
                    o.setPhone(rs.getString("Phone"));
                    o.setTotal(rs.getDouble("Total"));
                    o.setStatus(rs.getString("Status"));
                    list.add(o);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public void updateStatus(int orderId, String status) {
        String sql = "UPDATE dbo.Orders SET Status = ? WHERE OrderID = ?";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public int countOrders() {
        String sql = "SELECT COUNT(*) FROM dbo.Orders";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
}