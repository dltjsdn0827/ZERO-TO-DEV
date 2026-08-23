<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="study.StudyDAO, study.StudyDTO" %>
<%
    String userId = (String) session.getAttribute("userId");
    String idParam = request.getParameter("id");
    
    if (idParam == null) { response.sendRedirect("StudyMain.jsp"); return; }
    int postId = Integer.parseInt(idParam);
    StudyDAO dao = new StudyDAO();
    StudyDTO post = dao.getPostById(postId);
    
    if (post == null) { response.sendRedirect("StudyMain.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= post.getTitle() %> - 상세 보기</title>
    <link rel="stylesheet" href="../CSS/CSS.css">
</head>
<body>
    <header class="header">
        <!-- 기존 헤더 영역과 동일하므로 생략하지 않고 그대로 둡니다 -->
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
                <a href="../MemberServlet?action=logout" class="btn-primary">로그아웃</a>
            <% } %>
        </div>
    </header>

    <main class="main-content center-layout">
        <!-- 이 하얀 카드 컨테이너 안에 모든 것이 순서대로 들어가야 합니다 -->
        <div class="post-detail-container">
            
            <!-- 1. 제목 -->
            <h2 class="post-title"><%= post.getTitle() %></h2>
            
            <!-- 2. 작성자 -->
            <div class="post-meta">
                <span>작성자: <%= post.getAuthor() %></span>
            </div>
            
            <!-- 3. 이미지 (제목 바로 아래, 내용 위) -->
            <% if(post.getImagePath() != null && !post.getImagePath().isEmpty()) { %>
                <div style="text-align: center; margin-bottom: 30px;">
                    <img src="../<%= post.getImagePath() %>" alt="학습 자료 이미지" style="max-width: 100%; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
                </div>
            <% } %>
            
            <!-- 4. 텍스트 내용 -->
            <div class="post-content">
                <%= post.getContent().replace("\n", "<br>") %>
            </div>
            
            <!-- 5. 버튼 그룹 -->
            <div class="post-actions">
                <button type="button" class="btn-text" onclick="location.href='StudyMain.jsp'" style="border: 1px solid #ccc;">목록으로</button>
                <% if("admin".equals(userId) || (userId != null && userId.equals(post.getAuthor()))) { %>
                    <button type="button" class="btn-primary" onclick="location.href='update.jsp?id=<%= post.getPostId() %>'">수정 및 삭제</button>
                <% } %>
            </div>
        </div>
    </main>
</body>
</html>