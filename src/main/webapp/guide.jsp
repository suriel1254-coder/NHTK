
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ja">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>NHTK | 定着ガイド</title>

    <link rel="stylesheet" href="<c:url value='/css/common_header.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/common_footer.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/guide.css'/>">
</head>

<body>

    <!-- 공통 헤더 -->
    <jsp:include page="/common_header.jsp" />


    <!-- 지역 설정 -->
    <c:set var="osaka" value="${param.city eq 'osaka'}"/>
    <c:set var="city" value="${osaka ? '大阪市' : '新宿区'}"/>


    <main class="guide">

        <!-- 현재 페이지 경로 -->
        <div class="crumb">
            <a href="<c:url value='/index'/>">HOME</a>
            / 定着ガイド / <c:out value="${city}"/>
        </div>


        <!-- ========================================
             1. 지역 소개
        ========================================= -->

        <section class="hero">

            <div>
                <h1>
                    ${osaka ? '大阪府（大阪市）' : '東京都（新宿区）'}
                </h1>

                <h2>定着ガイドと行政手続きのご案内</h2>

                <p>
                    ${city}での生活と定着に必要な手続きや<br>
                    行政情報を、まとめて確認できます。
                </p>
            </div>

            <c:choose>

                <c:when test="${osaka}">
                    <div class="hero-placeholder">
                        OSAKA
                    </div>
                </c:when>

                <c:otherwise>
                    <img src="<c:url value='/images/guide-tokyo.png'/>"
                         alt="東京の風景">
                </c:otherwise>

            </c:choose>

        </section>


        <!-- ========================================
             2. 상단 카테고리 메뉴
        ========================================= -->

        <nav class="tabs">

            <a href="#settle">定着ガイド</a>
            <a href="#admin">行政手続き</a>
            <a href="#check">チェックリスト</a>
            <a href="#local">地域情報</a>

        </nav>


        <!-- ========================================
             3. 정착 가이드
        ========================================= -->

        <section id="settle">

            <h2 class="section-title">定着ガイド</h2>

            <div class="tiles">


                <!-- 집 구하기 -->

                <c:url var="detailUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="home"/>
                    <c:param name="city" value="${osaka ? 'osaka' : 'shinjuku'}"/>
                </c:url>

                <a class="tile pink" href="${detailUrl}">

                    <span class="symbol" aria-hidden="true">⌂</span>

                    <span>
                        <strong>住まい探し</strong>
                        <small>賃貸契約・初期費用の案内</small>
                    </span>

                    <b>›</b>

                </a>


                <!-- 통신 개통 -->

                <c:url var="detailUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="phone"/>
                    <c:param name="city" value="${osaka ? 'osaka' : 'shinjuku'}"/>
                </c:url>

                <a class="tile yellow" href="${detailUrl}">

                    <span class="symbol" aria-hidden="true">▯</span>

                    <span>
                        <strong>通信の契約</strong>
                        <small>携帯電話・インターネット</small>
                    </span>

                    <b>›</b>

                </a>


                <!-- 은행 계좌 개설 -->

                <c:url var="detailUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="bank"/>
                    <c:param name="city" value="${osaka ? 'osaka' : 'shinjuku'}"/>
                </c:url>

                <a class="tile blue" href="${detailUrl}">

                    <span class="symbol" aria-hidden="true">▤</span>

                    <span>
                        <strong>銀行口座の開設</strong>
                        <small>口座開設の手順と必要書類</small>
                    </span>

                    <b>›</b>

                </a>


                <!-- 건강보험 가입 -->

                <c:url var="detailUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="insurance"/>
                    <c:param name="city" value="${osaka ? 'osaka' : 'shinjuku'}"/>
                </c:url>

                <a class="tile green" href="${detailUrl}">

                    <span class="symbol" aria-hidden="true">♡</span>

                    <span>
                        <strong>健康保険の加入</strong>
                        <small>健康保険の手続き</small>
                    </span>

                    <b>›</b>

                </a>

            </div>

        </section>


        <!-- ========================================
             4. 지역별 행정 안내
        ========================================= -->

        <section id="admin">

            <h2 class="section-title">
                ${city}の行政手続き
            </h2>

            <div class="tiles">


                <!-- 전입 신고 -->

                <c:url var="detailUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="move"/>
                    <c:param name="city" value="${osaka ? 'osaka' : 'shinjuku'}"/>
                </c:url>

                <a class="tile purple" href="${detailUrl}">

                    <span class="symbol" aria-hidden="true">▣</span>

                    <span>
                        <strong>転入届</strong>
                        <small>住所登録の手続き</small>
                    </span>

                    <b>›</b>

                </a>


                <!-- 재류카드 -->

                <c:url var="detailUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="residence"/>
                    <c:param name="city" value="${osaka ? 'osaka' : 'shinjuku'}"/>
                </c:url>

                <a class="tile blue" href="${detailUrl}">

                    <span class="symbol" aria-hidden="true">▣</span>

                    <span>
                        <strong>在留カード</strong>
                        <small>発行・更新の手続き</small>
                    </span>

                    <b>›</b>

                </a>


                <!-- 마이넘버 -->

                <c:url var="detailUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="number"/>
                    <c:param name="city" value="${osaka ? 'osaka' : 'shinjuku'}"/>
                </c:url>

                <a class="tile pink" href="${detailUrl}">

                    <span class="symbol" aria-hidden="true">▤</span>

                    <span>
                        <strong>マイナンバー</strong>
                        <small>取得方法と利用案内</small>
                    </span>

                    <b>›</b>

                </a>


                <!-- 구청 안내 -->

                <c:url var="detailUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="office"/>
                    <c:param name="city" value="${osaka ? 'osaka' : 'shinjuku'}"/>
                </c:url>

                <a class="tile yellow" href="${detailUrl}">

                    <span class="symbol" aria-hidden="true">▥</span>

                    <span>
                        <strong>区役所の案内</strong>
                        <small>所在地・受付時間・主な窓口</small>
                    </span>

                    <b>›</b>

                </a>

            </div>

        </section>


        <!-- ========================================
             5. 체크리스트 및 지역 정보
        ========================================= -->

        <div class="bottom">


            <!-- 정착 체크리스트 -->

            <section id="check" class="tile blue">

                <div>

                    <h2>チェックリスト</h2>

                    <p>日本での定着に向けた準備</p>

                    <label>
                        <input type="checkbox">
                        住まいを探す
                    </label>

                    <label>
                        <input type="checkbox">
                        必要な行政手続きを確認する
                    </label>

                </div>

            </section>


            <!-- 지역 정보 -->

            <section id="local" class="tile purple">

                <div>

                    <h2>地域情報（${city}）</h2>

                    <p>地域の公式情報を確認しましょう。</p>

                    <c:choose>

                        <c:when test="${osaka}">

                            <a href="https://www.city.osaka.lg.jp/">
                                大阪市公式サイト ›
                            </a>

                        </c:when>

                        <c:otherwise>

                            <a href="https://www.city.shinjuku.lg.jp/">
                                新宿区公式サイト ›
                            </a>

                        </c:otherwise>

                    </c:choose>

                </div>

            </section>

        </div>

    </main>


    <!-- 공통 푸터 -->
    <jsp:include page="/common_footer.jsp" />

</body>

</html>
