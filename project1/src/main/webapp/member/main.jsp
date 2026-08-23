<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% String userId = (String) session.getAttribute("userId"); %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>웹 해킹 및 네트워크 학습 플랫폼</title>
    <link rel="stylesheet" href="../CSS/CSS.css">
</head>
<body>
    <header class="header">
        <div class="header-left">
            <div class="logo-space"><img src="../image/logo.png"></div>
            <!-- 요구사항: 좌측 상단 메뉴 추가 -->
            <nav class="nav-menu">
                <a href="../Study/StudyMain.jsp">학습</a>
                <a href="#">커뮤니티</a>
                <a href="#">퀴즈</a>
            </nav>
        </div>
        <div class="header-right">
            <div class="search-box">
                <input type="text" placeholder="검색어 입력">
                <button type="button" class="btn-search">🔍</button>
            </div>
            <% if (userId == null) { %>
                <a href="login.jsp" class="btn-primary">로그인</a>
            <% } else { %>
                <!-- 요구사항: 프로필 버튼을 이미지 형태로 변경 -->
                <a href="profile.jsp" class="profile-icon">
                    <img src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0iI2NjYyI+PHBhdGggZD0iTTEyIDJDMi40OCAyIDIgNi40OCAyIDEyczQuNDggMTAgMTAgMTAgMTAtNC40OCAxMC0xMFMyMS41MiAyIDEyIDJ6bTAgM2MxLjY2IDAgMyAxLjM0IDMgM3MtMS4zNCAzLTMgMy0zLTEuMzQtMy0zIDEuMzQtMyAzLTN6bTAgMTQuMmMtMi41IDAtNC43MS0xLjI4LTYtMy4yMi4wMy0xLjk5IDQtMy4wOCA2LTMuMDggMiwgMCA1Ljk3IDEuMDkgNiAzLjA4LTEuMjkgMS45NC0zLjUgMy4yMi02IDMuMjJ6Ii8+PC9zdmc+" alt="프로필">
                </a>
                <% if(userId.equals("admin")) { %>
                    <a href="admin.jsp" class="btn-primary" style="background-color: #333;">관리자</a>
                <% } %>
                <a href="../MemberServlet?action=logout" class="btn-primary">로그아웃</a>
            <% } %>
        </div>
    </header>
    
    <main class="main-content">
        <!-- 요구사항: 다채로운 메인 화면 구성 -->
        <section class="hero-section">
           <h1>학습하세요!</h1>
            <p>초보자부터 전문가까지, 체계적인 커리큘럼으로 지금 바로 시작하세요.</p>
            <a href="../Study/StudyMain.jsp" class="btn-primary btn-large">학습 시작하기</a>
        </section>
        
        <section class="features">
            <div class="feature-card">
                <h3>📚 체계적인 학습</h3>
                <p>웹 기초부터 심화 네트워크 원리까지 단계별로 차근차근 배울 수 있습니다.</p>
            </div>
            <div class="feature-card">
                <h3>💡 실전 퀴즈</h3>
                <p>배운 내용을 즉시 퀴즈로 점검하고, 부족한 개념을 확실하게 내 것으로 만드세요.</p>
            </div>
            <div class="feature-card">
                <h3>💬 커뮤니티</h3>
                <p>다른 학습자들과 지식을 공유하고 토론하며 함께 성장하는 공간입니다.</p>
            </div>
        </section>
    </main>
</body>
</html>