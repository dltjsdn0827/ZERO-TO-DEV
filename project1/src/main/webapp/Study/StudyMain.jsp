<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="study.StudyDAO, study.StudyDTO, java.util.List" %>
<%
    String userId = (String) session.getAttribute("userId");
    StudyDAO dao = new StudyDAO();
    List<StudyDTO> posts = dao.getAllPosts();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>학습 게시판</title>
    <link rel="stylesheet" href="../CSS/CSS.css">
</head>
<body>
    <!-- 상단 헤더 (공통) -->
    <header class="header">
        <div class="header-left">
            <div class="logo-space"><a href="../member/main.jsp" style="display:block; width:100%; height:100%;"></a></div>
            <nav class="nav-menu">
                <a href="StudyMain.jsp" style="color: #5865F2;">학습</a>
                <a href="#">커뮤니티</a>
                <a href="#">퀴즈</a>
            </nav>
        </div>
        <div class="header-right">
            <% if (userId == null) { %>
                <a href="../member/login.jsp" class="btn-primary">로그인</a>
            <% } else { %>
                <a href="../member/profile.jsp" class="profile-icon">
                    <img src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0iI2NjYyI+PHBhdGggZD0iTTEyIDJDMi40OCAyIDIgNi40OCAyIDEyczQuNDggMTAgMTAgMTAgMTAtNC40OCAxMC0xMFMyMS41MiAyIDEyIDJ6bTAgM2MxLjY2IDAgMyAxLjM0IDMgM3MtMS4zNCAzLTMgMy0zLTEuMzQtMy0zIDEuMzQtMyAzLTN6bTAgMTQuMmMtMi41IDAtNC43MS0xLjI4LTYtMy4yMi4wMy0xLjk5IDQtMy4wOCA2LTMuMDggMiwgMCA1Ljk3IDEuMDkgNiAzLjA4LTEuMjkgMS45NC0zLjUgMy4yMi02IDMuMjJ6Ii8+PC9zdmc+" alt="프로필">
                </a>
                <% if(userId.equals("admin")) { %>
                    <a href="../member/admin.jsp" class="btn-primary" style="background-color: #333;">관리자</a>
                <% } %>
                <a href="../MemberServlet?action=logout" class="btn-primary">로그아웃</a>
            <% } %>
        </div>
    </header>

    <main class="main-content">
        <div class="study-header">
            <h2>📚 학습 자료실</h2>
            <% if("admin".equals(userId)) { %>
                <a href="write.jsp" class="btn-primary">글 작성하기</a>
            <% } %>
        </div>

        <div class="study-grid">
            <% for(StudyDTO p : posts) { %>
                <!-- 카드 전체에 클릭 이벤트와 마우스 포인터 스타일 적용 -->
                <div class="study-card" onclick="location.href='detail.jsp?id=<%= p.getPostId() %>'" style="cursor: pointer;">
                    <h3><%= p.getTitle() %></h3>
                    <p class="author">작성자: <%= p.getAuthor() %></p>
                    <p class="content-preview"><%= p.getContent() %></p>
                    
                    <!-- 수정/삭제 버튼은 상세 페이지(detail.jsp)로 옮겼으므로 여기서는 제거하거나 유지해도 무방합니다. -->
                </div>
            <% } %>
            <% if(posts.isEmpty()) { %>
                <p style="color: #777;">등록된 학습 자료가 없습니다.</p>
            <% } %>
        </div>
    </main>
</body>
</html>