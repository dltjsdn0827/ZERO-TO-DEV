<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userId = (String) session.getAttribute("userId");
    if(!"admin".equals(userId)) {
        response.sendRedirect("StudyMain.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>학습 자료 작성</title>
    <link rel="stylesheet" href="../CSS/CSS.css">
</head>
<body class="center-layout">
    <div class="form-container" style="max-width: 600px;">
        <h2>새 학습 자료 작성</h2>
        <!-- 실제 이미지 업로드 구현은 별도 라이브러리(cos.jar 등)가 필요하므로 일단 UI만 제공 -->
        <!-- enctype 추가된 폼 -->
        <form action="../StudyController?action=write" method="post" enctype="multipart/form-data">
            <input type="text" name="title" placeholder="강의 제목" required class="input-field">
            <input type="file" name="image" class="input-field" accept="image/*" title="이미지 첨부">
            <textarea name="content" placeholder="강의 내용을 입력하세요..." required class="input-field" style="height: 200px; resize: none;"></textarea>
            <button type="submit" class="btn-primary full-width">등록하기</button>
            <button type="button" class="btn-text full-width" onclick="history.back()">취소</button>
        </form>
    </div>
</body>
</html>