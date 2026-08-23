<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="member.MemberDAO, member.MemberDTO, java.util.List" %>
<%
    // admin 계정이 아니면 접근 불가
    String userId = (String) session.getAttribute("userId");
    if(userId == null || !userId.equals("admin")) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    MemberDAO dao = new MemberDAO();
    List<MemberDTO> list = dao.getAllMembers();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>관리자 페이지</title>
    <link rel="stylesheet" href="../CSS/CSS.css">
</head>
<body>
    <header class="header">
        <div class="header-left">
            <h2 style="color:#5865F2;">Admin Dashboard</h2>
        </div>
        <div class="header-right">
            <a href="main.jsp" class="btn-text">메인으로</a>
            <a href="../MemberServlet?action=logout" class="btn-primary">로그아웃</a>
        </div>
    </header>

    <div class="admin-container">
        <h2>가입된 회원 목록</h2>
        <div class="admin-stats">
            총 가입 인원 : <span><%= list.size() %></span> 명
        </div>
        
        <table class="admin-table">
            <thead>
                <tr>
                    <th>아이디</th>
                    <th>이름</th>
                    <th>이메일</th>
                    <th>비밀번호</th>
                </tr>
            </thead>
            <tbody>
                <% for(MemberDTO m : list) { %>
                <tr>
                    <td><%= m.getId() %></td>
                    <td><%= m.getName() %></td>
                    <td><%= m.getEmail() %></td>
                    <!-- 관리자 편의상 비밀번호 표시 (실제 서비스에선 마스킹 권장) -->
                    <td><%= m.getPassword() %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>