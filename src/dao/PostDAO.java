package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Post;
import util.DBConnection;

public class PostDAO {

    // 게시글 추가 메소드
    public boolean addPost(Post post) {
        String sql = "INSERT INTO POSTS (TITLE, CONTENT, POST_DATE) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, post.getTitle());
            pstmt.setString(2, post.getContent());
            pstmt.setDate(3, new java.sql.Date(post.getPostDate().getTime()));

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 모든 게시글 조회 메소드
    public List<Post> getPosts() {
        List<Post> posts = new ArrayList<>();
        String sql = "SELECT * FROM POSTS ORDER BY POST_DATE DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                Post post = new Post();
                post.setPostId(rs.getInt("POSTID"));
                post.setTitle(rs.getString("TITLE"));
                post.setContent(rs.getString("CONTENT"));
                post.setPostDate(rs.getDate("POST_DATE"));
                posts.add(post);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return posts;
    }
    
    // 게시글 검색 메소드 (새로 추가)
    public List<Post> searchPosts(String keyword) {
        List<Post> posts = new ArrayList<>();
        String sql = "SELECT * FROM POSTS WHERE TITLE LIKE ? OR CONTENT LIKE ? ORDER BY POST_DATE DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, "%" + keyword + "%");
            pstmt.setString(2, "%" + keyword + "%");

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Post post = new Post();
                    post.setPostId(rs.getInt("POSTID"));
                    post.setTitle(rs.getString("TITLE"));
                    post.setContent(rs.getString("CONTENT"));
                    post.setPostDate(rs.getDate("POST_DATE"));
                    posts.add(post);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return posts;
    }
    
    // 게시글 삭제 메소드
    public boolean deletePost(int postId) {
        String sql = "DELETE FROM POSTS WHERE POSTID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, postId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}