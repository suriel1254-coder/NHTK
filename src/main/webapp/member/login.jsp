<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NHTK - ログイン</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Zen+Maru+Gothic:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common_header.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common_footer.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
</head>
<body>

<jsp:include page="/common_header.jsp"/>

<main class="login-page">
    <div class="login-background"></div>
    <section class="login-container">
        <div class="login-card">
            <div class="login-brand">NHTK</div>
            <h1>ログイン</h1>
            <p class="login-description">日本での暮らしを、もっと便利に。</p>

            <c:if test="${not empty sessionScope.memberMessage}">
                <div class="login-message">${sessionScope.memberMessage}</div>
                <c:remove var="memberMessage" scope="session"/>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="post" class="login-form">
                <input type="hidden" name="t_gubun" value="login">

                <div class="form-group">
                    <label for="t_id">ID</label>
                    <input type="text" id="t_id" name="t_id" placeholder="IDを入力してください" required>
                </div>

                <div class="form-group">
                    <label for="t_password">パスワード</label>
                    <input type="password" id="t_password" name="t_password" placeholder="パスワードを入力してください" required>
                </div>

                <button type="submit" class="login-submit">ログイン</button>
            </form>

            <a href="${pageContext.request.contextPath}/Member" class="signup-link">
                新規会員登録
            </a>

            <a href="${pageContext.request.contextPath}/index" class="home-link">ホームへ戻る</a>
        </div>
    </section>
</main>

<jsp:include page="/common_footer.jsp"/>

</body>
</html>