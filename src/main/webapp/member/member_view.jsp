<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>会員情報</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/member/member_view.css">
</head>
<body>

<%@ include file="../common_header.jsp" %>

<main class="member-view-page">
    <section class="member-view-container">

        <div class="member-view-heading">
            <span class="member-view-label">MY PAGE</span>
            <h1>会員情報</h1>
            <p>ご登録いただいた会員情報をご確認いただけます。</p>
        </div>

        <c:choose>
            <c:when test="${not empty t_dto}">

                <div class="member-view-card">

                    <div class="member-view-card-title">
                        <div>
                            <h2>プロフィール</h2>
                            <p>登録されている情報</p>
                        </div>
                        <div class="member-icon">M</div>
                    </div>

                    <div class="member-info-list">

                        <div class="member-info-row">
                            <span class="info-label">会員ID</span>
                            <span class="info-value">${t_dto.id}</span>
                        </div>

                        <div class="member-info-row">
                            <span class="info-label">お名前</span>
                            <span class="info-value">${t_dto.name}</span>
                        </div>

                        <div class="member-info-row">
                            <span class="info-label">メールアドレス</span>
                            <span class="info-value">${t_dto.email}</span>
                        </div>

                        <div class="member-info-row">
                            <span class="info-label">電話番号</span>
                            <span class="info-value">${t_dto.phoneCountryCode} ${t_dto.phone}</span>
                        </div>

                        <div class="member-info-row">
                            <span class="info-label">居住地域</span>
                            <span class="info-value">${t_dto.area}</span>
                        </div>

                        <div class="member-info-row">
                            <span class="info-label">都道府県</span>
                            <span class="info-value">${t_dto.jp_Area}</span>
                        </div>

                        <div class="member-info-row">
                            <span class="info-label">登録日</span>
                            <span class="info-value">${t_dto.reg_date}</span>
                        </div>

                        <div class="member-info-row">
                            <span class="info-label">最終更新日</span>
                            <span class="info-value">
                                <c:choose>
                                    <c:when test="${not empty t_dto.update_date}">
                                        ${t_dto.update_date}
                                    </c:when>
                                    <c:otherwise>
                                        -
                                    </c:otherwise>
                                </c:choose>
                            </span>
                        </div>

                    </div>

                    <div class="member-view-buttons">
                        <a href="${pageContext.request.contextPath}/index" class="member-button home-button">
                            ホームへ戻る
                        </a>
                    </div>

                </div>

            </c:when>

            <c:otherwise>

                <div class="member-view-empty">
                    <p>会員情報を確認できません。</p>
                    <a href="${pageContext.request.contextPath}/login" class="member-button home-button">
                        ログインページへ
                    </a>
                </div>

            </c:otherwise>
        </c:choose>

    </section>
</main>

<%@ include file="../common_footer.jsp" %>

</body>
</html>