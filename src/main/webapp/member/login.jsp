<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>


<%-- Servlet 경로 설정 --%>

<c:url var="indexUrl" value="/Index" />

<c:url var="memberUrl" value="/Member" />


<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>NHTK - ログイン</title>

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Zen+Maru+Gothic:wght@400;500;700;900&amp;display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css'/>">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css'/>">

    <link rel="stylesheet"
          href="<c:url value='/css/login.css'/>">

</head>

<body>

    <%-- 공통 헤더 --%>

    <jsp:include page="/common_header.jsp"/>


    <main class="login-page">

        <div class="login-background"></div>

        <section class="login-container">

            <div class="login-card">

                <div class="login-brand">
                    NHTK
                </div>

                <h1>ログイン</h1>

                <p class="login-description">
                    日本での暮らしを、もっと便利に。
                </p>


                <%-- 로그인 결과 메시지 --%>

                <c:if test="${not empty sessionScope.memberMessage}">

                    <div class="login-message">

                        <c:out value="${sessionScope.memberMessage}"/>

                    </div>

                    <c:remove var="memberMessage"
                              scope="session"/>

                </c:if>


                <%-- =====================================
                     로그인 처리
                ====================================== --%>

                <form action="${memberUrl}"
                      method="post"
                      class="login-form">

                    <input type="hidden"
                           name="t_gubun"
                           value="login">


                    <%-- 아이디 --%>

                    <div class="form-group">

                        <label for="t_id">
                            ID
                        </label>

                        <input type="text"
                               id="t_id"
                               name="t_id"
                               placeholder="IDを入力してください"
                               autocomplete="username"
                               required>

                    </div>


                    <%-- 비밀번호 --%>

                    <div class="form-group">

                        <label for="t_password">
                            パスワード
                        </label>

                        <input type="password"
                               id="t_password"
                               name="t_password"
                               placeholder="パスワードを入力してください"
                               autocomplete="current-password"
                               required>

                    </div>


                    <%-- 로그인 버튼 --%>

                    <button type="submit"
                            class="login-submit">

                        ログイン

                    </button>

                </form>


                <%-- =====================================
                     회원가입 화면 이동
                ====================================== --%>

                <form action="${memberUrl}"
                      method="post"
                      class="login-move-form">

                    <input type="hidden"
                           name="t_gubun"
                           value="write">

                    <button type="submit"
                            class="signup-link">

                        新規会員登録

                    </button>

                </form>


                <%-- =====================================
                     메인 화면 이동
                ====================================== --%>

                <form action="${indexUrl}"
                      method="post"
                      class="login-move-form">

                    <button type="submit"
                            class="home-link">

                        ホームへ戻る

                    </button>

                </form>

            </div>

        </section>

    </main>


    <%-- 공통 푸터 --%>

    <jsp:include page="/common_footer.jsp"/>

</body>

</html>