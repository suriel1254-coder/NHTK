<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>


<%-- Servlet 경로 --%>

<c:url var="indexUrl" value="/Index" />

<c:url var="memberUrl" value="/Member" />


<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>NHTK - 会員情報</title>

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css'/>">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css'/>">

	<link rel="stylesheet"
	      href="<c:url value='/css/member_view.css'/>">

</head>

<body>

    <%-- 공통 헤더 --%>

    <jsp:include page="/common_header.jsp"/>


    <main class="member-view-page">

        <section class="member-view-container">


            <%-- 상단 제목 --%>

            <div class="member-view-heading">

                <span class="member-view-label">
                    MY PAGE
                </span>

                <h1>会員情報</h1>

                <p>
                    ご登録いただいた会員情報をご確認いただけます。
                </p>

            </div>


            <%-- 처리 결과 메시지 --%>

            <c:if test="${not empty sessionScope.memberMessage}">

                <div class="member-message">

                    <c:out value="${sessionScope.memberMessage}"/>

                </div>

                <c:remove var="memberMessage"
                          scope="session"/>

            </c:if>


            <c:choose>

                <c:when test="${not empty t_dto}">

                    <div class="member-view-card">

                        <div class="member-view-card-title">

                            <div>

                                <h2>プロフィール</h2>

                                <p>登録されている情報</p>

                            </div>

                            <div class="member-icon">
                                M
                            </div>

                        </div>


                        <div class="member-info-list">


                            <%-- 회원 아이디 --%>

                            <div class="member-info-row">

                                <span class="info-label">
                                    会員ID
                                </span>

                                <span class="info-value">

                                    <c:out value="${t_dto.id}"/>

                                </span>

                            </div>


                            <%-- 회원 이름 --%>

                            <div class="member-info-row">

                                <span class="info-label">
                                    お名前
                                </span>

                                <span class="info-value">

                                    <c:out value="${t_dto.name}"/>

                                </span>

                            </div>


                            <%-- 이메일 --%>

                            <div class="member-info-row">

                                <span class="info-label">
                                    メールアドレス
                                </span>

                                <span class="info-value">

                                    <c:out value="${t_dto.email}"/>

                                </span>

                            </div>


                            <%-- 전화번호 --%>

                            <div class="member-info-row">

                                <span class="info-label">
                                    電話番号
                                </span>

                                <span class="info-value">

                                    <c:out value="${t_dto.phoneCountryCode}"/>

                                    <c:out value="${t_dto.phone}"/>

                                </span>

                            </div>


                            <%-- 거주 지역 --%>

                            <div class="member-info-row">

                                <span class="info-label">
                                    居住地域
                                </span>

                                <span class="info-value">

                                    <c:out value="${t_dto.area}"/>

                                </span>

                            </div>


                            <%-- 도도부현 --%>

                            <div class="member-info-row">

                                <span class="info-label">
                                    都道府県
                                </span>

                                <span class="info-value">

                                    <c:out value="${t_dto.jp_Area}"/>

                                </span>

                            </div>


                            <%-- 가입일 --%>

                            <div class="member-info-row">

                                <span class="info-label">
                                    登録日
                                </span>

                                <span class="info-value">

                                    <c:out value="${t_dto.reg_date}"/>

                                </span>

                            </div>


                            <%-- 최종 수정일 --%>

                            <div class="member-info-row">

                                <span class="info-label">
                                    最終更新日
                                </span>

                                <span class="info-value">

                                    <c:choose>

                                        <c:when test="${not empty t_dto.update_date}">

                                            <c:out value="${t_dto.update_date}"/>

                                        </c:when>

                                        <c:otherwise>

                                            -

                                        </c:otherwise>

                                    </c:choose>

                                </span>

                            </div>

                        </div>


                        <%-- 메인 화면 이동 --%>

                        <div class="member-view-buttons">

                            <form action="${indexUrl}"
                                  method="post">

                                <button type="submit"
                                        class="member-button home-button">

                                    ホームへ戻る

                                </button>

                            </form>

                        </div>

                    </div>

                </c:when>


                <c:otherwise>

                    <div class="member-view-empty">

                        <p>
                            会員情報を確認できません。
                        </p>

                        <form action="${memberUrl}"
                              method="post">

                            <input type="hidden"
                                   name="t_gubun"
                                   value="loginPage">

                            <button type="submit"
                                    class="member-button home-button">

                                ログインページへ

                            </button>

                        </form>

                    </div>

                </c:otherwise>

            </c:choose>

        </section>

    </main>


    <%-- 공통 푸터 --%>

    <jsp:include page="/common_footer.jsp"/>

</body>

</html>