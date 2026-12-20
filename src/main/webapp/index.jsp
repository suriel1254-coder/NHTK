<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>


<%-- Servlet 경로 설정 --%>

<c:url var="indexUrl" value="/Index" />

<c:url var="regionUrl" value="/Region" />

<c:url var="costUrl" value="/CostSimulator" />

<c:url var="checklistUrl" value="/Checklist" />

<c:url var="communityUrl" value="/Community" />


<%-- 인덱스 시안 이미지 --%>

<c:url var="designImage"
       value="/images/nhtk_index_design.png" />


<!DOCTYPE html>

<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>NHTK | 日本で暮らすための道しるべ</title>


    <%-- 폰트 --%>

    <link rel="stylesheet"
          href="https://fonts.googleapis.com/css2?family=Zen+Maru+Gothic:wght@500&amp;display=swap">


    <%-- 인덱스 CSS --%>

    <link rel="stylesheet"
          href="<c:url value='/css/index.css' />">


    <%-- 공통 헤더 CSS --%>

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css' />">


    <%-- 공통 푸터 CSS --%>

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css' />">

</head>


<body>

    <div class="home-screen">


        <%-- =====================================
             공통 헤더
        ====================================== --%>

        <jsp:include page="/common_header.jsp" />


        <main class="home">


            <%-- =====================================
                 왼쪽 소개 영역
            ====================================== --%>

            <section class="intro"
                     aria-labelledby="home-title">


                <%-- 메인 NHTK 로고 --%>

                <svg class="main-logo"
                     viewBox="88 120 435 150"
                     role="img"
                     aria-label="NHTK"
                     focusable="false">

                    <image href="${designImage}"
                           x="0"
                           y="0"
                           width="1592"
                           height="988" />

                </svg>


                <%-- 메인 제목 --%>

                <h1 id="home-title">

                    日本で暮らすための道しるべ。

                </h1>


                <%-- 메인 소개 문구 --%>

                <p class="intro-text">

                    住まい、生活費、地域情報。<br>

                    日本での暮らしに必要な情報を、ひとつに。

                </p>


                <%-- =====================================
                     왼쪽 서비스 메뉴
                ====================================== --%>

                <form class="illustrated-menu"
                      method="post"
                      action="${indexUrl}"
                      aria-label="サービス一覧">


                    <c:forEach var="menu"
                               items="${applicationScope.nhtkMenus}">

                        <c:choose>


                            <%-- 지역 찾기 --%>

                            <c:when test="${menu[0] eq 'map'}">

                                <a class="illustrated-menu-link"
                                   href="#region-map"
                                   aria-label="${menu[1]}">

                                    <svg viewBox="${menu[2]}"
                                         aria-hidden="true"
                                         focusable="false">

                                        <image href="${designImage}"
                                               width="1592"
                                               height="988" />

                                    </svg>

                                </a>

                            </c:when>


                            <%-- 생활비 시뮬레이션 --%>

                            <c:when test="${menu[0] eq 'cost'}">

                                <button class="illustrated-menu-link"
                                        type="submit"
                                        formaction="${costUrl}"
                                        aria-label="${menu[1]}">

                                    <svg viewBox="${menu[2]}"
                                         aria-hidden="true"
                                         focusable="false">

                                        <image href="${designImage}"
                                               width="1592"
                                               height="988" />

                                    </svg>

                                </button>

                            </c:when>


                            <%-- 정착 체크리스트 --%>

                            <c:when test="${menu[0] eq 'checklist'}">

                                <button class="illustrated-menu-link"
                                        type="submit"
                                        formaction="${checklistUrl}"
                                        aria-label="${menu[1]}">

                                    <svg viewBox="${menu[2]}"
                                         aria-hidden="true"
                                         focusable="false">

                                        <image href="${designImage}"
                                               width="1592"
                                               height="988" />

                                    </svg>

                                </button>

                            </c:when>


                            <%-- 커뮤니티 --%>

                            <c:when test="${menu[0] eq 'community'}">

                                <button class="illustrated-menu-link"
                                        type="submit"
                                        formaction="${communityUrl}"
                                        aria-label="コミュニティー">

                                    <svg viewBox="${menu[2]}"
                                         aria-hidden="true"
                                         focusable="false">

                                        <image href="${designImage}"
                                               width="1592"
                                               height="988" />


                                        <%-- 커뮤니티 마지막 장음 추가 --%>

                                        <path class="menu-long-vowel"
                                              d="M 405 870 L 422 870" />

                                    </svg>

                                </button>

                            </c:when>


                        </c:choose>

                    </c:forEach>


                </form>

            </section>


            <%-- =====================================
                 오른쪽 일본 지도
            ====================================== --%>

            <section class="map-section"
                     id="region-map"
                     tabindex="-1"
                     aria-labelledby="map-heading">


                <%-- 지도 안내 문구 --%>

                <h2 class="map-heading"
                    id="map-heading">

                    気になる地域を<br>

                    選んでみよう！

                </h2>


                <%-- =====================================
                     지역별 지도 클릭 영역 설정
                ====================================== --%>

                <svg class="map-clip-definitions"
                     width="0"
                     height="0"
                     aria-hidden="true"
                     focusable="false">

                    <defs>

                        <c:forEach var="region"
                                   items="${applicationScope.nhtkRegions}">

                            <c:if test="${not empty region.shape}">

                                <clipPath id="hit-${region.id}"
                                          clipPathUnits="objectBoundingBox">

                                    <path
                                        transform="scale(0.00065104166667 0.0009765625)"
                                        d="${region.shape}" />

                                </clipPath>

                            </c:if>

                        </c:forEach>

                    </defs>

                </svg>


                <%-- =====================================
                     지역 지도 POST 전송
                ====================================== --%>

                <form class="region-map-form"
                      method="post"
                      action="${regionUrl}"
                      aria-label="日本の地域を選択">


                    <div class="region-map-layers">


                        <c:forEach var="region"
                                   items="${applicationScope.nhtkRegions}">


                            <c:if test="${not empty region.shape}">


                                <%-- 지역별 이미지 경로 --%>

                                <c:url var="regionImage"
                                       value="/images/${region.file}" />


                                <%-- 지역별 클릭 버튼 --%>

                                <button class="region-hit"
                                        type="submit"
                                        name="region"
                                        value="${region.id}"
                                        aria-label="${region.name}の地域ガイド"
                                        style="--hit-shape: url(#hit-${region.id});">

                                </button>


                                <%-- 지역별 지도 이미지 --%>

                                <img class="region-picture"
                                     src="${regionImage}"
                                     alt=""
                                     width="1536"
                                     height="1024"
                                     style="--center-x: ${region.centerX}%;
                                            --center-y: ${region.centerY}%;">


                            </c:if>


                        </c:forEach>


                    </div>

                </form>


                <%-- =====================================
                     지역 이름으로 선택하기
                ====================================== --%>

                <details class="region-list">

                    <summary>

                        地域名から選ぶ

                    </summary>


                    <form class="region-name-form"
                          method="post"
                          action="${regionUrl}">


                        <c:forEach var="region"
                                   items="${applicationScope.nhtkRegions}">


                            <button type="submit"
                                    name="region"
                                    value="${region.id}">

                                <c:out value="${region.name}" />

                            </button>


                        </c:forEach>


                    </form>

                </details>


            </section>


        </main>


        <%-- =====================================
             하단 후지산 및 도쿄타워 배경
        ====================================== --%>

        <jsp:include page="/home_scenery.jsp" />


    </div>


    <%-- =====================================
         공통 푸터
    ====================================== --%>

    <jsp:include page="/common_footer.jsp" />


</body>

</html>