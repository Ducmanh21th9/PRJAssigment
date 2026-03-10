package dao;

import enums.SubscriptionTier;
import model.Subscription;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.time.LocalDate;

/**
 * DAO cho bảng Subscriptions.
 *
 * Thiết kế dựa trên script trong PROJECT_ANALYSIS_AND_ROADMAP.md.
 * Nếu bảng chưa tồn tại, các hàm sẽ ném lỗi SQL – cần chạy script trước.
 */
public class SubscriptionDAO {

    /**
     * Tạo bản ghi subscription mới khi user nâng cấp/hạ cấp gói.
     */
    public void createSubscription(int userId, SubscriptionTier tier,
                                   LocalDate start, LocalDate end,
                                   double price, String status) {
        String sql = """
                INSERT INTO Subscriptions(UserID, Tier, StartDate, EndDate, Price, Status, CreatedAt)
                VALUES(?,?,?,?,?,?,GETDATE())
                """;

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setString(2, tier.name());
            ps.setTimestamp(3, start != null ? Timestamp.valueOf(start.atStartOfDay()) : null);
            ps.setTimestamp(4, end != null ? Timestamp.valueOf(end.atStartOfDay()) : null);
            ps.setDouble(5, price);
            ps.setString(6, status);

            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /**
     * Lấy subscription ACTIVE mới nhất của user (nếu có).
     */
    public Subscription getLatestActiveByUserId(int userId) {
        String sql = """
                SELECT TOP 1 SubscriptionID, UserID, Tier, StartDate, EndDate, Price, Status
                FROM Subscriptions
                WHERE UserID = ? AND Status = 'ACTIVE'
                ORDER BY StartDate DESC
                """;

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Subscription s = new Subscription();
                    s.setSubscriptionId(rs.getInt("SubscriptionID"));
                    s.setUserId(rs.getInt("UserID"));
                    s.setTier(SubscriptionTier.fromString(rs.getString("Tier")));

                    Timestamp startTs = rs.getTimestamp("StartDate");
                    Timestamp endTs = rs.getTimestamp("EndDate");
                    s.setStartDate(startTs != null ? startTs.toLocalDateTime().toLocalDate() : null);
                    s.setEndDate(endTs != null ? endTs.toLocalDateTime().toLocalDate() : null);

                    s.setPrice(rs.getDouble("Price"));
                    s.setStatus(rs.getString("Status"));
                    return s;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}

