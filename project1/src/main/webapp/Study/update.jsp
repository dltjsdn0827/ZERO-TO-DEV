<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="study.StudyDAO, study.StudyDTO" %>
<%
    String userId = (String) session.getAttribute("userId");
    int postId = Integer.parseInt(request.getParameter("id"));
    
    StudyDAO dao = new StudyDAO();
    StudyDTO post = dao.getPostById(postId);
    
    if(post == null || userId == null || (!userId.equals("admin") && !userId.equals(post.getAuthor()))) {
        response.sendRedirect("StudyMain.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>학습 자료 관리</title>
    <link rel="stylesheet" href="../CSS/CSS.css">
</head>
<body class="center-layout">
    <div class="form-container" style="max-width: 600px;">
        <h2>학습 자료 수정</h2>
        
        <!-- 파일 업로드를 위해 enctype 필수 추가 -->
        <form action="../StudyController?action=update" method="post" enctype="multipart/form-data">
            <input type="hidden" name="postId" value="<%= post.getPostId() %>">
            <!-- 기존 이미지 경로를 백업으로 넘겨줌 -->
            <input type="hidden" name="existingImage" value="<%= post.getImagePath() != null ? post.getImagePath() : "" %>">
            
            <input type="text" name="title" value="<%= post.getTitle() %>" required class="input-field">
            
            <!-- 이미지 관리 영역 -->
            <div style="text-align: left; margin-bottom: 20px; padding: 15px; border: 1px solid #e1e4e8; border-radius: 8px; background: #f8f9fa;">
                <label style="font-weight: bold; display: block; margin-bottom: 10px;">이미지 수정:</label>
                
                <% if(post.getImagePath() != null && !post.getImagePath().isEmpty()) { %>
                    <div style="margin-bottom: 15px; display: flex; align-items: center; gap: 15px;">
                        <img src="../<%= post.getImagePath() %>" alt="현재 이미지" style="max-height: 80px; border-radius: 4px; border: 1px solid #ccc;">
                        <label style="color: #ed4245; font-weight: bold; cursor: pointer;">
                            <input type="checkbox" name="deleteImage" value="true"> 기존 사진 삭제하기
                        </label>
                    </div>
                <% } else { %>
                    <p style="font-size: 13px; color: #777; margin-bottom: 10px;">현재 등록된 이미지가 없습니다.</p>
                <% } %>
                
                <input type="file" name="image" class="input-field" accept="image/*" style="margin-bottom: 0;">
                <p style="font-size: 12px; color: #72767d; margin-top: 5px;">* 새로운 이미지를 선택하면 기존 이미지는 덮어씌워집니다.</p>
            </div>
            
            <textarea name="content" required class="input-field" style="height: 250px; resize: none;"><%= post.getContent() %></textarea>
            <button type="submit" class="btn-primary full-width">수정 완료</button>
            <button type="button" class="btn-text full-width" onclick="history.back()">취소</button>
        </form>
        
        <div class="delete-section">
            <form action="../StudyController?action=delete" method="post" onsubmit="return confirm('이 게시글을 정말 삭제하시겠습니까?');">
                <input type="hidden" name="postId" value="<%= post.getPostId() %>">
                <button type="submit" class="btn-danger full-width">게시글 완전 삭제</button>
            </form>
        </div>
    </div>
</body>
</html>