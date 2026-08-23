<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>로그인</title>
    <link rel="stylesheet" href="../CSS/CSS.css">
</head>
<body class="center-layout">
    <div class="form-container">
        <h2>로그인</h2>
        <form action="../MemberServlet?action=login" method="post">
            <input type="text" name="id" placeholder="아이디" required class="input-field">
            <input type="password" name="password" placeholder="비밀번호" required class="input-field">
            <button type="submit" id="loginBtn" class="btn-primary full-width">로그인</button>
        </form>
        <div class="form-links"><a href="signup.jsp">회원가입</a></div>
    </div>

    <script>
        const loginBtn = document.getElementById('loginBtn');
        let fails = parseInt(localStorage.getItem('loginFails') || "0");
        let lockUntil = localStorage.getItem('lockUntil');

        function checkLock() {
            if (lockUntil && Date.now() < parseInt(lockUntil)) {
                loginBtn.disabled = true;
                loginBtn.style.backgroundColor = "#ccc";
                let remaining = Math.ceil((parseInt(lockUntil) - Date.now()) / 1000);
                loginBtn.innerText = remaining + "초 후 시도";
                setTimeout(checkLock, 1000);
            } else {
                loginBtn.disabled = false;
                loginBtn.style.backgroundColor = "";
                loginBtn.innerText = "로그인";
                if(lockUntil) {
                    localStorage.removeItem('loginFails');
                    localStorage.removeItem('lockUntil');
                    fails = 0;
                }
            }
        }

        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.has('error')) {
            fails++;
            localStorage.setItem('loginFails', fails);
            if (fails >= 5) {
                localStorage.setItem('lockUntil', Date.now() + 60000);
            }
            window.history.replaceState({}, document.title, "login.jsp");
        }
        checkLock();
    </script>
</body>
</html>