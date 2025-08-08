package dao;

import java.sql.*;
import model.User;
import util.DBConnection; // DBConnection 클래스 import

public class UserDAO {
    // (기존의 dbUrl, dbUser, dbPass 필드와 static 블록 제거)

    public boolean registerUser(User user) {
        String sql = "INSERT INTO USERS (USERID, PASSWORD, USERNAME, EMAIL) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection(); // 수정된 부분
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, user.getUserId());
            pstmt.setString(2, user.getPassword());
            pstmt.setString(3, user.getUserName());
            pstmt.setString(4, user.getEmail());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public User loginUser(String userId, String password) {
        String sql = "SELECT USERID, USERNAME, EMAIL FROM USERS WHERE USERID = ? AND PASSWORD = ?";
        User user = null;
        try (Connection conn = DBConnection.getConnection(); // 수정된 부분
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, userId);
            pstmt.setString(2, password);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    user = new User();
                    user.setUserId(rs.getString("USERID"));
                    user.setUserName(rs.getString("USERNAME"));
                    user.setEmail(rs.getString("EMAIL"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }
}