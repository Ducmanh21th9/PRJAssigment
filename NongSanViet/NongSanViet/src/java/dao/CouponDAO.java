package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;

public class CouponDAO {

    public Coupon getValidCoupon(String code, double subtotal) {
        String sql = """
            SELECT Code, DiscountType, Value, MinSubtotal, MaxDiscount, StartDate, EndDate, UsageLimit, UsedCount, IsActive
            FROM dbo.Coupons
            WHERE Code = ? AND IsActive = 1
        """;

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, code);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;

                String type = rs.getString("DiscountType");
                double value = rs.getDouble("Value");
                double minSubtotal = rs.getDouble("MinSubtotal");
                Double maxDiscount = (rs.getObject("MaxDiscount") == null) ? null : rs.getDouble("MaxDiscount");

                LocalDate start = (rs.getDate("StartDate") == null) ? null : rs.getDate("StartDate").toLocalDate();
                LocalDate end = (rs.getDate("EndDate") == null) ? null : rs.getDate("EndDate").toLocalDate();
                Integer usageLimit = (rs.getObject("UsageLimit") == null) ? null : rs.getInt("UsageLimit");
                int usedCount = rs.getInt("UsedCount");

                if (subtotal < minSubtotal) return null;

                LocalDate today = LocalDate.now();
                if (start != null && today.isBefore(start)) return null;
                if (end != null && today.isAfter(end)) return null;
                if (usageLimit != null && usedCount >= usageLimit) return null;

                return new Coupon(code, type, value, maxDiscount, minSubtotal);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public record Coupon(String code, String type, double value, Double maxDiscount, double minSubtotal) { }
}