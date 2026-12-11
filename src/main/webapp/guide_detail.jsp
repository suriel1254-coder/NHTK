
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


    <!-- ========================================
         1. 지역 설정 및 이전 페이지 경로
    ========================================= -->

    <c:set var="cityKey"
           value="${param.city eq 'osaka' ? 'osaka' : 'shinjuku'}"/>

    <c:url var="back" value="/guide.jsp">
        <c:param name="city" value="${cityKey}"/>
    </c:url>


    <main class="guide">

        <!-- 현재 페이지 경로 -->

        <div class="crumb">
            <a href="${back}">定着ガイド</a> / 詳細
        </div>


        <div class="detail-layout">

            <!-- ========================================
                 2. 왼쪽 사이드 메뉴
            ========================================= -->

            <aside>

                <h2>定着ガイド</h2>


                <!-- 집 구하기 -->

                <c:url var="topicUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="home"/>
                    <c:param name="city" value="${cityKey}"/>
                </c:url>

                <a class="side-link ${param.topic eq 'home' ? 'active' : ''}"
                   href="${topicUrl}">
                    住まい探し ›
                </a>


                <!-- 통신 개통 -->

                <c:url var="topicUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="phone"/>
                    <c:param name="city" value="${cityKey}"/>
                </c:url>

                <a class="side-link ${param.topic eq 'phone' ? 'active' : ''}"
                   href="${topicUrl}">
                    通信の契約 ›
                </a>


                <!-- 은행 계좌 개설 -->

                <c:url var="topicUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="bank"/>
                    <c:param name="city" value="${cityKey}"/>
                </c:url>

                <a class="side-link ${param.topic eq 'bank' ? 'active' : ''}"
                   href="${topicUrl}">
                    銀行口座の開設 ›
                </a>


                <!-- 건강보험 가입 -->

                <c:url var="topicUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="insurance"/>
                    <c:param name="city" value="${cityKey}"/>
                </c:url>

                <a class="side-link ${param.topic eq 'insurance' ? 'active' : ''}"
                   href="${topicUrl}">
                    健康保険の加入 ›
                </a>


                <!-- 전입 신고 -->

                <c:url var="topicUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="move"/>
                    <c:param name="city" value="${cityKey}"/>
                </c:url>

                <a class="side-link ${param.topic eq 'move' ? 'active' : ''}"
                   href="${topicUrl}">
                    転入届 ›
                </a>


                <!-- 재류카드 -->

                <c:url var="topicUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="residence"/>
                    <c:param name="city" value="${cityKey}"/>
                </c:url>

                <a class="side-link ${param.topic eq 'residence' ? 'active' : ''}"
                   href="${topicUrl}">
                    在留カード ›
                </a>


                <!-- 마이넘버 -->

                <c:url var="topicUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="number"/>
                    <c:param name="city" value="${cityKey}"/>
                </c:url>

                <a class="side-link ${param.topic eq 'number' ? 'active' : ''}"
                   href="${topicUrl}">
                    マイナンバー ›
                </a>


                <!-- 구청 안내 -->

                <c:url var="topicUrl" value="/guide_detail.jsp">
                    <c:param name="topic" value="office"/>
                    <c:param name="city" value="${cityKey}"/>
                </c:url>

                <a class="side-link ${param.topic eq 'office' ? 'active' : ''}"
                   href="${topicUrl}">
                    区役所の案内 ›
                </a>

            </aside>


            <!-- ========================================
                 3. 정착 가이드 상세 본문
            ========================================= -->

            <article>

                <c:choose>


                    <!-- ========================================
                         3-1. 집 구하기
                    ========================================= -->

                    <c:when test="${empty param.topic or param.topic eq 'home'}">

                        <h1>住まい探し</h1>

                        <p>
                            日本での賃貸物件の探し方や契約の流れを紹介します。
                        </p>


                        <!-- 페이지 주요 내용 -->

                        <div class="tile pink">
                            このページでわかること：
                            物件の探し方・契約の流れ・初期費用
                        </div>


                        <!-- 매물 찾는 방법 -->

                        <h2>1　物件の探し方</h2>

                        <div class="tiles three">

                            <div class="tile blue">
                                不動産サイトで探す
                            </div>

                            <div class="tile yellow">
                                不動産会社で相談する
                            </div>

                            <div class="tile purple">
                                知人・コミュニティで探す
                            </div>

                        </div>


                        <!-- 계약 절차 -->

                        <h2>2　契約の流れ</h2>

                        <div class="steps">
                            物件を探す → 内見 → 申し込み → 審査 → 契約 → 入居
                        </div>


                        <!-- 초기 비용 -->

                        <h2>3　初期費用</h2>

                        <p>
                            敷金・礼金・仲介手数料・前家賃など、
                            物件によって異なります。
                        </p>


                        <!-- 주의사항 -->

                        <h2>4　注意すべきポイント</h2>

                        <p>
                            契約条件、保証会社、退去時の費用を確認しましょう。
                        </p>

                    </c:when>


                    <!-- ========================================
                         3-2. 통신 개통
                    ========================================= -->

                    <c:when test="${param.topic eq 'phone'}">

                        <h1>通信の契約</h1>

                        <p>詳細情報は準備中です。</p>

                    </c:when>


                    <!-- ========================================
                         3-3. 은행 계좌 개설
                    ========================================= -->

                    <c:when test="${param.topic eq 'bank'}">

                        <h1>銀行口座の開設</h1>

                        <p>詳細情報は準備中です。</p>

                    </c:when>


                    <!-- ========================================
                         3-4. 건강보험 가입
                    ========================================= -->

                    <c:when test="${param.topic eq 'insurance'}">

                        <h1>健康保険の加入</h1>

                        <p>詳細情報は準備中です。</p>

                    </c:when>


                    <!-- ========================================
                         3-5. 전입 신고
                    ========================================= -->

                    <c:when test="${param.topic eq 'move'}">

                        <h1>転入届</h1>

                        <p>詳細情報は準備中です。</p>

                    </c:when>


                    <!-- ========================================
                         3-6. 재류카드
                    ========================================= -->

                    <c:when test="${param.topic eq 'residence'}">

                        <h1>在留カード</h1>

                        <p>詳細情報は準備中です。</p>

                    </c:when>


                    <!-- ========================================
                         3-7. 마이넘버
                    ========================================= -->

                    <c:when test="${param.topic eq 'number'}">

                        <h1>マイナンバー</h1>

                        <p>詳細情報は準備中です。</p>

                    </c:when>


                    <!-- ========================================
                         3-8. 구청 안내
                    ========================================= -->

                    <c:when test="${param.topic eq 'office'}">

                        <h1>区役所の案内</h1>

                        <p>詳細情報は準備中です。</p>

                    </c:when>


                    <!-- 잘못된 페이지 접근 -->

                    <c:otherwise>

                        <p>ガイドが見つかりません。</p>

                    </c:otherwise>

                </c:choose>

            </article>

        </div>

    </main>


    <!-- 공통 푸터 -->
    <jsp:include page="/common_footer.jsp" />

</body>

</html>
