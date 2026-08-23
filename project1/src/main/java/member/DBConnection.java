package member;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName("oracle.jdbc.OracleDriver");
            String url = "jdbc:oracle:thin:@localhost:1521:XE"; 
            String id = "system";
            String pw = "5254";
            
            conn = DriverManager.getConnection(url, id, pw);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }

    // DB 연결 테스트용 main 메서드
    public static void main(String[] args) {
        Connection conn = getConnection();
        if (conn != null) {
            System.out.println("데이터베이스 연결 성공!");
        } else {
            System.out.println("데이터베이스 연결 실패!");
        }
    }
}