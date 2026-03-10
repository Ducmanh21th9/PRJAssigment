package dao;

import model.User;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    public User login(String usernameOrEmail, String password) {
        String sql = """
            SELECT UserId, Username, FullName, Email, Role
                   FROM dbo.Users
                   WHERE IsActive = 1
                     AND (Username = ? OR Email = ?)
                     AND [Password] = ?
            """;

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, usernameOrEmail);
            ps.setString(2, usernameOrEmail);
            ps.setString(3, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User u = new User();
                    u.setUserId(rs.getInt("UserId"));
                    u.setUsername(rs.getString("Username"));
                    u.setFullName(rs.getString("FullName"));
                    u.setEmail(rs.getString("Email"));
                    u.setRole(rs.getString("Role"));
                    u.setActive(true);
                    return u;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    /** Kiểm tra username hoặc email đã tồn tại hay chưa (dùng cho đăng ký). */
    public boolean existsByUsernameOrEmail(String username, String email) {
        String sql = """
                SELECT 1
                FROM dbo.Users
                WHERE Username = ? OR Email = ?
                """;
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, email);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    /** Tạo tài khoản MEMBER mới với mật khẩu dạng text (phù hợp cấu trúc DB hiện tại). */
    public void createMember(String username, String fullName, String email, String rawPassword) {
        String sql = """
                INSERT INTO dbo.Users(Username, FullName, Email, [Password], Role, IsActive)
                VALUES(?,?,?,?,?,1)
                """;
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, fullName);
            ps.setString(3, email);
            ps.setString(4, rawPassword);
            ps.setString(5, "MEMBER");

            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /** Cập nhật hồ sơ cơ bản: họ tên + email, có kiểm tra trùng email. */
    public boolean updateProfile(int userId, String fullName, String email) {
        String checkSql = """
                SELECT 1
                FROM dbo.Users
                WHERE Email = ? AND UserId <> ?
                """;
        String updateSql = """
                UPDATE dbo.Users
                SET FullName = ?, Email = ?
                WHERE UserId = ?
                """;

        try (Connection con = DBUtil.getConnection()) {
            // kiểm tra trùng email
            try (PreparedStatement check = con.prepareStatement(checkSql)) {
                check.setString(1, email);
                check.setInt(2, userId);
                try (ResultSet rs = check.executeQuery()) {
                    if (rs.next()) {
                        return false; // email đã được dùng bởi user khác
                    }
                }
            }

            try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                ps.setString(1, fullName);
                ps.setString(2, email);
                ps.setInt(3, userId);
                ps.executeUpdate();
            }
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    /** Cập nhật mật khẩu cho user theo UserId. */
    public boolean updatePassword(int userId, String newPassword) {
        String sql = "UPDATE dbo.Users SET [Password] = ? WHERE UserId = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, newPassword);
            ps.setInt(2, userId);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public java.util.List<User> getAllUsers() {
        String sql = """
            SELECT UserId, Username, FullName, Email, Role, IsActive
            FROM dbo.Users
            ORDER BY UserId DESC
        """;

        java.util.List<User> users = new java.util.ArrayList<>();

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                User u = new User();
                u.setUserId(rs.getInt("UserId"));
                u.setUsername(rs.getString("Username"));
                u.setFullName(rs.getString("FullName"));
                u.setEmail(rs.getString("Email"));
                u.setRole(rs.getString("Role"));
                u.setActive(rs.getBoolean("IsActive"));
                users.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return users;
    }

    public void updateActive(int userId, boolean active) {
        String sql = "UPDATE dbo.Users SET IsActive = ? WHERE UserId = ?";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setBoolean(1, active);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public int countUsers() {
        String sql = "SELECT COUNT(*) FROM dbo.Users";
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