<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="member.MemberDAO, member.MemberDTO" %>
<%
    String userId = (String) session.getAttribute("userId");
    if(userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    MemberDAO dao = new MemberDAO();
    MemberDTO member = dao.getMember(userId);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>프로필</title>
    <link rel="stylesheet" href="../CSS/CSS.css">
</head>
<body class="center-layout">
    <div class="form-container profile-container">
        <h2>프로필 정보</h2>
        <form action="../MemberServlet?action=update" method="post">
            <input type="text" value="<%= member.getId() %>" class="input-field" disabled>
            <input type="text" name="name" value="<%= member.getName() %>" required class="input-field">
            <input type="password" name="password" value="<%= member.getPassword() %>" required class="input-field">
            <input type="text" name="email" value="<%= member.getEmail() %>" required class="input-field">
            <button type="submit" class="btn-primary full-width">수정하기</button>
        </form>
        <div class="delete-section">
            <button type="button" class="btn-danger full-width" onclick="confirmDelete()">회원 탈퇴</button>
        </div>
    </div>

    <script>
        function confirmDelete() {
            if(confirm("회원 탈퇴하시겠습니까?")) {
                location.href = "../MemberServlet?action=delete";
            }
        }
    </script>
</body>
</html>