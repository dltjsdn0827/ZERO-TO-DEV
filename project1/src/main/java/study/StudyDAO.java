package study;

import member.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class StudyDAO {
    
    // 글 작성 (post_id는 자동 증가 방식 적용)
	public boolean insertPost(StudyDTO post) {
        String sql = "INSERT INTO STUDY (post_id, title, content, author, image_path) VALUES ((SELECT NVL(MAX(post_id), 0) + 1 FROM STUDY), ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, post.getTitle());
            pstmt.setString(2, post.getContent());
            pstmt.setString(3, post.getAuthor());
            pstmt.setString(4, post.getImagePath()); // 추가
            return pstmt.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    // 전체 글 목록 조회
    public List<StudyDTO> getAllPosts() {
        List<StudyDTO> list = new ArrayList<>();
        String sql = "SELECT * FROM STUDY ORDER BY post_id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
            	list.add(new StudyDTO(rs.getInt("post_id"), rs.getString("title"), rs.getString("content"), rs.getString("author"), rs.getString("image_path")));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 특정 글 조회
    public StudyDTO getPostById(int postId) {
        String sql = "SELECT * FROM STUDY WHERE post_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, postId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return new StudyDTO(
                        rs.getInt("post_id"), rs.getString("title"), 
                        rs.getString("content"), rs.getString("author"), 
                        rs.getString("image_path") // 추가
                    );
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // 글 수정
    public boolean updatePost(StudyDTO post) {
        // SQL문에 image_path = ? 추가
        String sql = "UPDATE STUDY SET title = ?, content = ?, image_path = ? WHERE post_id = ?";
        try (java.sql.Connection conn = member.DBConnection.getConnection();
             java.sql.PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, post.getTitle());
            pstmt.setString(2, post.getContent());
            pstmt.setString(3, post.getImagePath()); // 추가된 부분
            pstmt.setInt(4, post.getPostId());
            return pstmt.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    // 글 삭제
    public boolean deletePost(int postId) {
        String sql = "DELETE FROM STUDY WHERE post_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, postId);
            return pstmt.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}