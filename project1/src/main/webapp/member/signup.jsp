<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>회원가입</title>
    <link rel="stylesheet" href="../CSS/CSS.css">
</head>
<body class="center-layout">
    <div class="form-container">
        <h2>회원가입</h2>
        <form action="../MemberServlet?action=signup" method="post" onsubmit="return validateEmail()">
            <input type="text" name="id" placeholder="아이디" required class="input-field">
            <input type="text" name="name" placeholder="이름" required class="input-field">
            <input type="password" name="password" placeholder="비밀번호" required class="input-field">
            <input type="text" id="email" name="email" placeholder="이메일" required class="input-field">
            <button type="submit" class="btn-primary full-width">가입하기</button>
        </form>
    </div>

    <script>
        function validateEmail() {
            const email = document.getElementById('email').value;
            if (!email.includes('@')) {
                alert("양식에 맞게 작성해주세요");
                return false;
            }
            return true;
        }
    </script>
</body>
</html>