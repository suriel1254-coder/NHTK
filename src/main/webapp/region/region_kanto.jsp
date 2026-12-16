<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="root"
    value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="ja">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>
    NHTK | ${regionTitle}
</title>

<!-- 기존 공통 스타일 -->
<link rel="stylesheet"
      href="${root}/css/index.css">

<!-- 지역 공통 스타일 -->
<link rel="stylesheet"
      href="${root}/css/region.css">

</head>

<body class="region-body">

    <!-- =====================================
         공통 헤더
    ====================================== -->

    <jsp:include page="/common_header.jsp" />


    <!-- =====================================
         지역 페이지
    ====================================== -->

    <main class="region-page region-${regionCode}">

        <div class="region-container">


            <!-- =================================
                 상단 지역 소개
            ================================== -->

            <section class="region-hero">


                <!-- 왼쪽 지역 설명 -->

                <div class="region-info">

                    <div class="region-breadcrumb">

                        <form action="${root}/Index"
                              method="post">

                            <button type="submit">
                                HOME
                            </button>

                        </form>

                        <span>/</span>

                        <form action="${root}/Index"
                              method="post">

                            <button type="submit">
                                地域ガイド
                            </button>

                        </form>

                        <span>/</span>

                        <span>
                            ${regionName}
                        </span>

                    </div>


                    <!-- 지역 제목 -->

                    <h1 class="region-title">

                        ${regionTitle}

                    </h1>


                    <!-- 영문 지역명 -->

                    <div class="region-english">

                        <span class="region-point"></span>

                        <span>
                            ${regionEnglish}
                        </span>

                    </div>


                    <!-- 포함 지역 -->

                    <p class="region-description">

                        ${regionDescription}

                    </p>

                </div>


                <%-- =====================================
				     오른쪽 사진 및 지도
				====================================== --%>
				
				<div class="region-visual">
				
				    <%-- 지역 대표 사진 --%>
				
				    <c:url var="photoUrl"
				           value="/images/region_${regionCode}.jpg" />
				
				    <div class="region-photo">
				
				        <img src="${photoUrl}"
				             alt="${regionTitle}の風景">
				
				    </div>
				
				
				    <%-- 지역별 지도 파일 및 좌표 설정 --%>
				
				    <c:choose>
				
				        <c:when test="${regionCode eq 'hokkaido'}">
				
				            <c:url var="mapUrl"
				                   value="/images/北海道.png" />
				
				            <c:set var="mapViewBox"
				                   value="935 15 484 354" />
				
				        </c:when>
				
				
				        <c:when test="${regionCode eq 'tohoku'}">
				
				            <c:url var="mapUrl"
				                   value="/images/tohoku.png" />
				
				            <c:set var="mapViewBox"
				                   value="927 305 256 316" />
				
				        </c:when>
				
				
				        <c:when test="${regionCode eq 'kanto'}">
				
				            <c:url var="mapUrl"
				                   value="/images/kanto.png" />
				
				            <c:set var="mapViewBox"
				                   value="878 550 242 262" />
				
				        </c:when>
				
				
				        <c:when test="${regionCode eq 'chubu'}">
				
				            <c:url var="mapUrl"
				                   value="/images/chubu.png" />
				
				            <c:set var="mapViewBox"
				                   value="647 439 343 238" />
				
				        </c:when>
				
				
				        <c:when test="${regionCode eq 'tokai'}">
				
				            <c:url var="mapUrl"
				                   value="/images/tokai.png" />
				
				            <c:set var="mapViewBox"
				                   value="685 621 301 263" />
				
				        </c:when>
				
				
				        <c:when test="${regionCode eq 'kansai'}">
				
				            <c:url var="mapUrl"
				                   value="/images/kansai.png" />
				
				            <c:set var="mapViewBox"
				                   value="532 574 209 319" />
				
				        </c:when>
				
				
				        <c:when test="${regionCode eq 'chugoku'}">
				
				            <c:url var="mapUrl"
				                   value="/images/chugoku.png" />
				
				            <c:set var="mapViewBox"
				                   value="321 562 260 203" />
				
				        </c:when>
				
				
				        <c:when test="${regionCode eq 'shikoku'}">
				
				            <c:url var="mapUrl"
				                   value="/images/shikoku.png" />
				
				            <c:set var="mapViewBox"
				                   value="385 735 199 228" />
				
				        </c:when>
				
				
				        <c:when test="${regionCode eq 'kyushu'}">
				
				            <c:url var="mapUrl"
				                   value="/images/kyushu.png" />
				
				            <c:set var="mapViewBox"
				                   value="129 655 276 362" />
				
				        </c:when>
				
				
				        <c:when test="${regionCode eq 'okinawa'}">
				
				            <c:url var="mapUrl"
				                   value="/images/okinawa.png" />
				
				            <c:set var="mapViewBox"
				                   value="1110 762 254 183" />
				
				        </c:when>
				
				    </c:choose>
				
				
				    <%-- 지도 출력 --%>
				
				    <div class="region-map">
				
				        <svg viewBox="${mapViewBox}"
				             preserveAspectRatio="xMaxYMax meet"
				             role="img"
				             aria-label="${regionTitle}の地図">
				
				            <image href="${mapUrl}"
				                   x="0"
				                   y="0"
				                   width="1536"
				                   height="1024" />
				
				        </svg>
				
				    </div>
				
				</div>

                </div>

            </section>


            <!-- =================================
                 생활 정보 카드
            ================================== -->

            <section class="region-card-list">


                <!-- =============================
                     1. 집세
                ============================== -->

                <form action="${root}/Region"
                      method="post"
                      class="region-card-form">

                    <input type="hidden"
                           name="region"
                           value="${regionCode}">

                    <input type="hidden"
                           name="category"
                           value="rent">

                    <button type="submit"
                            class="region-card card-rent">


                        <span class="region-card-icon">

                            <svg viewBox="0 0 100 100"
                                 aria-hidden="true">

                                <path
                                    d="M8 48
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

                                <path
                                    d="M67 25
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


                <!-- =============================
                     2. 평균 생활비
                ============================== -->

                <form action="${root}/Region"
                      method="post"
                      class="region-card-form">

                    <input type="hidden"
                           name="region"
                           value="${regionCode}">

                    <input type="hidden"
                           name="category"
                           value="cost">

                    <button type="submit"
                            class="region-card card-cost">


                        <span class="region-card-icon">

                            <svg viewBox="0 0 100 100"
                                 aria-hidden="true">

                                <rect
                                    x="7"
                                    y="23"
                                    width="86"
                                    height="55"
                                    rx="8">

                                </rect>

                                <path d="M7 40 H93"></path>

                                <rect
                                    x="21"
                                    y="55"
                                    width="15"
                                    height="8"
                                    rx="2">

                                </rect>

                                <path d="M59 57 H79"></path>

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


                <!-- =============================
                     3. 교통
                ============================== -->

                <form action="${root}/Region"
                      method="post"
                      class="region-card-form">

                    <input type="hidden"
                           name="region"
                           value="${regionCode}">

                    <input type="hidden"
                           name="category"
                           value="traffic">

                    <button type="submit"
                            class="region-card card-traffic">


                        <span class="region-card-icon">

                            <svg viewBox="0 0 100 100"
                                 aria-hidden="true">

                                <rect
                                    x="18"
                                    y="8"
                                    width="64"
                                    height="66"
                                    rx="14">

                                </rect>

                                <rect
                                    x="29"
                                    y="22"
                                    width="42"
                                    height="24"
                                    rx="2">

                                </rect>

                                <circle
                                    cx="33"
                                    cy="60"
                                    r="4">

                                </circle>

                                <circle
                                    cx="67"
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


            <!-- =================================
                 도도부현 선택
            ================================== -->

            <section class="region-prefecture">

                <h2 class="region-section-title">

                    <span class="region-point"></span>

                    都道府県から探す

                </h2>


                <div class="region-prefecture-list">

                    <c:forEach var="prefecture"
                               items="${prefectureList}">

                        <form action="${root}/Region"
                              method="post">

                            <input type="hidden"
                                   name="region"
                                   value="${regionCode}">

                            <input type="hidden"
                                   name="prefecture"
                                   value="${prefecture}">

                            <button type="submit"
                                    class="region-prefecture-button">

                                <c:out value="${prefecture}" />

                                <span class="region-arrow"></span>

                            </button>

                        </form>

                    </c:forEach>

                </div>

            </section>


            <!-- =================================
                 선택한 정보 표시
                 추후 상세 페이지 연결 예정
            ================================== -->

            <c:if test="${not empty param.category
                       or not empty param.prefecture}">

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

                            <c:out value="${param.prefecture}" />

                        </c:otherwise>

                    </c:choose>

                    <p>詳細情報は準備中です。</p>

                </section>

            </c:if>

        </div>


        <!-- =================================
             기존 하단 배경
        ================================== -->

        <div class="region-scenery">

            <jsp:include page="/home_scenery.jsp" />

        </div>

    </main>


    <!-- =====================================
         공통 푸터
    ====================================== -->

    <jsp:include page="/common_footer.jsp" />

</body>

</html>