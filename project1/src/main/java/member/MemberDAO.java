package member;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class MemberDAO {
    
    public boolean signup(MemberDTO member) {
        String sql = "INSERT INTO MEMBER (id, password, name, email) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, member.getId());
            pstmt.setString(2, member.getPassword());
            pstmt.setString(3, member.getName());
            pstmt.setString(4, member.getEmail());
            return pstmt.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean login(String id, String password) {
        String sql = "SELECT * FROM MEMBER WHERE id = ? AND password = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, id);
            pstmt.setString(2, password);
            try (ResultSet rs = pstmt.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    // 프로필 정보 조회 추가
    public MemberDTO getMember(String id) {
        String sql = "SELECT * FROM MEMBER WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if(rs.next()) {
                    return new MemberDTO(rs.getString("id"), rs.getString("password"), rs.getString("name"), rs.getString("email"));
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    public boolean update(MemberDTO member) {
        String sql = "UPDATE MEMBER SET password = ?, name = ?, email = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, member.getPassword());
            pstmt.setString(2, member.getName());
            pstmt.setString(3, member.getEmail());
            pstmt.setString(4, member.getId());
            return pstmt.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean delete(String id) {
        String sql = "DELETE FROM MEMBER WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

public java.util.List<MemberDTO> getAllMembers() {
    java.util.List<MemberDTO> list = new java.util.ArrayList<>();
    String sql = "SELECT * FROM MEMBER";
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql);
         ResultSet rs = pstmt.executeQuery()) {
        while(rs.next()) {
            list.add(new MemberDTO(rs.getString("id"), rs.getString("password"), rs.getString("name"), rs.getString("email")));
        }
    } catch (Exception e) { e.printStackTrace(); }
    return list;
}
}