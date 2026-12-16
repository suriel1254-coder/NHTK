<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>


<%-- Servlet 경로 --%>

<c:url var="indexUrl" value="/Index" />

<c:url var="regionUrl" value="/Region" />


<%-- 홋카이도 대표 사진 --%>

<c:url var="photoUrl"
       value="/images/region_hokkaido.jpg" />


<%-- 홋카이도 지도 --%>

<c:url var="mapUrl"
       value="/images/北海道.png" />


<%-- 홋카이도 주요 도시 목록 --%>

<c:set var="cityList"
       value="札幌,函館,旭川,小樽,帯広,釧路" />


<!DOCTYPE html>

<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>NHTK | 北海道</title>


    <%-- CSS --%>

    <link rel="stylesheet"
          href="<c:url value='/css/index.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/region.css' />">

</head>


<body class="region-body">


    <%-- 공통 헤더 --%>

    <jsp:include page="/common_header.jsp" />


    <%-- =====================================
         홋카이도 지역 페이지
    ====================================== --%>

    <main class="region-page region-hokkaido">

        <div class="region-container">


            <%-- =====================================
                 상단 지역 소개
            ====================================== --%>

            <section class="region-hero">


                <%-- 왼쪽 지역 설명 --%>

                <div class="region-info">


                    <%-- 현재 위치 --%>

                    <div class="region-breadcrumb">

                        <form action="${indexUrl}"
                              method="post">

                            <button type="submit">
                                HOME
                            </button>

                        </form>

                        <span>/</span>

                        <form action="${indexUrl}#region-map"
                              method="post">

                            <button type="submit">
                                地域ガイド
                            </button>

                        </form>

                        <span>/</span>

                        <span>北海道</span>

                    </div>


                    <%-- 지역 제목 --%>

                    <h1 class="region-title">

                        北海道

                    </h1>


                    <%-- 영문 지역명 --%>

                    <div class="region-english">

                        <span class="region-point"></span>

                        <span>
                            HOKKAIDO REGION
                        </span>

                    </div>


                    <%-- 홋카이도 주요 도시 --%>

                    <p class="region-description">

                        <c:forTokens var="city"
                                     items="${cityList}"
                                     delims=","
                                     varStatus="status"><c:out value="${city}" /><c:if test="${not status.last}">・</c:if></c:forTokens>

                    </p>

                </div>


                <%-- =====================================
                     오른쪽 사진 및 지도
                ====================================== --%>

                <div class="region-visual">


                    <%-- 홋카이도 대표 사진 --%>

                    <div class="region-photo">

                        <img src="${photoUrl}"
                             alt="北海道の風景">

                    </div>


                    <%-- 홋카이도 지도 --%>

                    <div class="region-map">

                        <svg viewBox="935 15 484 354"
                             preserveAspectRatio="xMaxYMax meet"
                             role="img"
                             aria-label="北海道の地図">

                            <image href="${mapUrl}"
                                   x="0"
                                   y="0"
                                   width="1536"
                                   height="1024" />

                        </svg>

                    </div>

                </div>

            </section>


            <%-- =====================================
                 생활 정보 카드
            ====================================== --%>

            <section class="region-card-list">


                <%-- =====================================
                     1. 집세
                ====================================== --%>

                <form action="${regionUrl}"
                      method="post"
                      class="region-card-form">

                    <input type="hidden"
                           name="region"
                           value="hokkaido">

                    <input type="hidden"
                           name="category"
                           value="rent">


                    <button type="submit"
                            class="region-card card-rent">


                        <%-- 집 아이콘 --%>

                        <span class="region-card-icon">

                            <svg viewBox="0 0 100 100"
                                 aria-hidden="true"
                                 focusable="false">

                                <path d="M8 48
                                         L47 15
                                         Q50 12 53 15
                                         L92 48
                                         H83
                                         V78
                                         Q83 85 76 85
                                         H60
                                         V63
                                         Q60 59 56 59
                                         H44
                                         Q40 59 40 63
                                         V85
                                         H24
                                         Q17 85 17 78
                                         V48
                                         Z">
                                </path>

                                <path d="M67 25
                                         V15
                                         H80
                                         V36">
                                </path>

                            </svg>

                        </span>


                        <span class="region-card-content">

                            <span class="region-card-title">

                                家賃相場

                            </span>

                            <span class="region-detail">

                                詳しく見る

                                <span class="region-arrow"></span>

                            </span>

                        </span>

                    </button>

                </form>


                <%-- =====================================
                     2. 평균 생활비
                ====================================== --%>

                <form action="${regionUrl}"
                      method="post"
                      class="region-card-form">

                    <input type="hidden"
                           name="region"
                           value="hokkaido">

                    <input type="hidden"
                           name="category"
                           value="cost">


                    <button type="submit"
                            class="region-card card-cost">


                        <%-- 카드 아이콘 --%>

                        <span class="region-card-icon">

                            <svg viewBox="0 0 100 100"
                                 aria-hidden="true"
                                 focusable="false">

                                <rect x="7"
                                      y="23"
                                      width="86"
                                      height="55"
                                      rx="8">
                                </rect>

                                <path d="M7 40 H93">
                                </path>

                                <rect x="21"
                                      y="55"
                                      width="15"
                                      height="8"
                                      rx="2">
                                </rect>

                                <path d="M59 57 H79">
                                </path>

                            </svg>

                        </span>


                        <span class="region-card-content">

                            <span class="region-card-title">

                                平均生活費

                            </span>

                            <span class="region-detail">

                                詳しく見る

                                <span class="region-arrow"></span>

                            </span>

                        </span>

                    </button>

                </form>


                <%-- =====================================
                     3. 교통
                ====================================== --%>

                <form action="${regionUrl}"
                      method="post"
                      class="region-card-form">

                    <input type="hidden"
                           name="region"
                           value="hokkaido">

                    <input type="hidden"
                           name="category"
                           value="traffic">


                    <button type="submit"
                            class="region-card card-traffic">


                        <%-- 전철 아이콘 --%>

                        <span class="region-card-icon">

                            <svg viewBox="0 0 100 100"
                                 aria-hidden="true"
                                 focusable="false">

                                <rect x="18"
                                      y="8"
                                      width="64"
                                      height="66"
                                      rx="14">
                                </rect>

                                <rect x="29"
                                      y="22"
                                      width="42"
                                      height="24"
                                      rx="2">
                                </rect>

                                <circle cx="33"
                                        cy="60"
                                        r="4">
                                </circle>

                                <circle cx="67"
                                        cy="60"
                                        r="4">
                                </circle>

                                <path d="M31 74 L18 93">
                                </path>

                                <path d="M69 74 L82 93">
                                </path>

                                <path d="M23 85 H77">
                                </path>

                            </svg>

                        </span>


                        <span class="region-card-content">

                            <span class="region-card-title">

                                交通アクセス

                            </span>

                            <span class="region-detail">

                                詳しく見る

                                <span class="region-arrow"></span>

                            </span>

                        </span>

                    </button>

                </form>

            </section>


            <%-- =====================================
                 홋카이도 주요 도시 선택
            ====================================== --%>

            <section class="region-prefecture">


                <%-- 도시 선택 제목 --%>

                <h2 class="region-section-title">

                    <span class="region-point"></span>

                    市町村から探す

                </h2>


                <%-- 도시 선택 버튼 --%>

                <div class="region-prefecture-list">


                    <c:forTokens var="city"
                                 items="${cityList}"
                                 delims=",">

                        <form action="${regionUrl}"
                              method="post">

                            <input type="hidden"
                                   name="region"
                                   value="hokkaido">

                            <input type="hidden"
                                   name="prefecture"
                                   value="北海道">

                            <input type="hidden"
                                   name="city"
                                   value="${city}市">


                            <button type="submit"
                                    class="region-prefecture-button">

                                <c:out value="${city}" />市

                                <span class="region-arrow"></span>

                            </button>

                        </form>

                    </c:forTokens>


                </div>

            </section>


            <%-- =====================================
                 선택한 항목 표시
            ====================================== --%>

            <c:if test="${not empty param.category
                       or not empty param.city}">

                <section class="region-selection">

                    <c:choose>

                        <c:when test="${param.category eq 'rent'}">

                            家賃相場

                        </c:when>

                        <c:when test="${param.category eq 'cost'}">

                            平均生活費

                        </c:when>

                        <c:when test="${param.category eq 'traffic'}">

                            交通アクセス

                        </c:when>

                        <c:otherwise>

                            <c:out value="${param.city}" />

                        </c:otherwise>

                    </c:choose>

                    <p>詳細情報は準備中です。</p>

                </section>

            </c:if>


        </div>


        <%-- 하단 풍경 배경 --%>

        <div class="region-scenery">

            <jsp:include page="/home_scenery.jsp" />

        </div>


    </main>


    <%-- 공통 푸터 --%>

    <jsp:include page="/common_footer.jsp" />


</body>

</html>