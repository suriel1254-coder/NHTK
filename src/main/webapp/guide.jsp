<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>


<%-- Servlet 경로 --%>

<c:url var="indexUrl" value="/Index" />

<c:url var="guideDetailUrl" value="/GuideDetail" />


<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>NHTK | 定着ガイド</title>

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css'/>">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css'/>">

    <link rel="stylesheet"
          href="<c:url value='/css/guide.css'/>">

</head>

<body>

    <%-- 공통 헤더 --%>

    <jsp:include page="/common_header.jsp" />


    <%-- 지역 데이터 불러오기 --%>

    <jsp:include page="/WEB-INF/guide_data/load_local.jsp"/>

    <c:set var="regionKey"
           value="${localRegionKey}"/>

    <c:set var="region"
           value="${localRegionName}"/>


    <main class="ng" data-region="${regionKey}">


        <%-- =====================================
             1. 현재 위치
        ====================================== --%>

        <div class="ng-crumb">

            <form action="${indexUrl}"
                  method="post"
                  class="ng-crumb-form">

                <button type="submit"
                        class="ng-crumb-button">
                    HOME
                </button>

            </form>

            <span>/</span>

            <span>定着ガイド</span>

            <span>/</span>

            <span>
                <c:out value="${region}"/>
            </span>

        </div>


        <%-- =====================================
             2. 상단 지역 소개
        ====================================== --%>

        <section class="ng-hero">

            <div>

                <h1>
                    <c:out value="${region}"/>
                </h1>

                <h2>
                    定着ガイドと行政手続きのご案内
                </h2>

                <p>
                    <c:out value="${region}"/>での生活と定着に必要な手続きや
                    <br>
                    行政情報を、まとめて確認できます。
                </p>

            </div>


            <c:choose>

                <c:when test="${not empty localData.image}">

                    <img class="ng-photo"
                         src="<c:url value='${localData.image}'/>"
                         alt="${region}の風景">

                </c:when>

                <c:otherwise>

                    <div class="ng-photo ng-placeholder">

                        <c:out value="${region}"/>
                        · 写真準備中

                    </div>

                </c:otherwise>

            </c:choose>

        </section>


        <%-- =====================================
             3. 상세 가이드 이동 공통 FORM
        ====================================== --%>

        <form action="${guideDetailUrl}"
              method="post"
              class="ng-guide-form"
              accept-charset="UTF-8">

            <%-- 선택한 지역 유지 --%>

            <input type="hidden"
                   name="region"
                   value="${regionKey}">


            <%-- =====================================
                 4. 상단 메뉴
            ====================================== --%>

            <nav class="ng-tabs">


                <%-- 정착 가이드 --%>

                <button type="submit"
                        name="topic"
                        value="home"
                        class="ng-tab-button">

                    <svg class="guide-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.65"
                         stroke-linecap="round"
                         stroke-linejoin="round"
                         aria-hidden="true">

                        <path d="M3 11 12 3l9 8
                                 M5 10v11h5v-7h4v7h5V10
                                 M16 5V3h3v5"/>

                    </svg>

                    定着ガイド

                </button>


                <%-- 행정 절차 --%>

                <button type="submit"
                        name="topic"
                        value="move"
                        class="ng-tab-button">

                    <svg class="guide-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.65"
                         stroke-linecap="round"
                         stroke-linejoin="round"
                         aria-hidden="true">

                        <path d="M3 22V8h5V2h8v6h5v14H3Z
                                 m7 0v-5h4v5
                                 M6 11v2m0 3v2
                                 m6-12v2m0 3v2
                                 m6-2v2m0 3v2"/>

                    </svg>

                    行政手続き

                </button>


                <%-- 체크리스트 --%>

                <button type="submit"
                        name="topic"
                        value="check"
                        class="ng-tab-button">

                    <svg class="guide-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.65"
                         stroke-linecap="round"
                         stroke-linejoin="round"
                         aria-hidden="true">

                        <rect x="4"
                              y="4"
                              width="16"
                              height="18"
                              rx="2"/>

                        <rect x="8"
                              y="2"
                              width="8"
                              height="4"
                              rx="2"
                              fill="white"/>

                        <path d="m7 11 2 2 4-4
                                 m1 3h3
                                 m-10 5 2 2 4-4
                                 m1 3h3"/>

                    </svg>

                    チェックリスト

                </button>


                <%-- 지역 정보 --%>

                <button type="submit"
                        name="topic"
                        value="local"
                        class="ng-tab-button">

                    <svg class="guide-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.65"
                         stroke-linecap="round"
                         stroke-linejoin="round"
                         aria-hidden="true">

                        <circle cx="12"
                                cy="12"
                                r="10"/>

                        <path d="M12 11v6m0-10h.01"/>

                    </svg>

                    地域情報

                </button>

            </nav>


            <%-- =====================================
                 5. 정착 가이드
            ====================================== --%>

            <section id="settle"
                     class="ng-section">

                <div class="ng-heading">

                    <h2>定着ガイド</h2>

                </div>


                <div class="ng-grid">


                    <%-- 집 구하기 --%>

                    <button type="submit"
                            name="topic"
                            value="home"
                            class="ng-card pink">

                        <svg class="guide-icon"
                             viewBox="0 0 24 24"
                             fill="none"
                             stroke="#c77594"
                             stroke-width="1.65"
                             stroke-linecap="round"
                             stroke-linejoin="round"
                             aria-hidden="true">

                            <path d="M3 11 12 3l9 8
                                     M5 10v11h5v-7h4v7h5V10
                                     M16 5V3h3v5"/>

                        </svg>

                        <span class="ng-card-text">

                            <strong>住まい探し</strong>

                            <small>賃貸契約・初期費用の案内</small>

                        </span>

                        <span class="ng-arrow"></span>

                    </button>


                    <%-- 통신 계약 --%>

                    <button type="submit"
                            name="topic"
                            value="phone"
                            class="ng-card yellow">

                        <svg class="guide-icon"
                             viewBox="0 0 24 24"
                             fill="none"
                             stroke="#b68b3e"
                             stroke-width="1.65"
                             stroke-linecap="round"
                             stroke-linejoin="round"
                             aria-hidden="true">

                            <rect x="6"
                                  y="2"
                                  width="12"
                                  height="20"
                                  rx="2"/>

                            <path d="M10 5h4m-3 14h2"/>

                        </svg>

                        <span class="ng-card-text">

                            <strong>通信の契約</strong>

                            <small>携帯電話・インターネット</small>

                        </span>

                        <span class="ng-arrow"></span>

                    </button>


                    <%-- 은행 계좌 개설 --%>

                    <button type="submit"
                            name="topic"
                            value="bank"
                            class="ng-card blue">

                        <svg class="guide-icon"
                             viewBox="0 0 24 24"
                             fill="none"
                             stroke="#388fb5"
                             stroke-width="1.65"
                             stroke-linecap="round"
                             stroke-linejoin="round"
                             aria-hidden="true">

                            <rect x="2"
                                  y="4"
                                  width="20"
                                  height="16"
                                  rx="3"/>

                            <path d="M2 9h20
                                     M5 14h5m-5 3h3"/>

                            <circle cx="17"
                                    cy="15"
                                    r="2"/>

                        </svg>

                        <span class="ng-card-text">

                            <strong>銀行口座の開設</strong>

                            <small>口座開設の手順と必要書類</small>

                        </span>

                        <span class="ng-arrow"></span>

                    </button>


                    <%-- 건강보험 가입 --%>

                    <button type="submit"
                            name="topic"
                            value="insurance"
                            class="ng-card green">

                        <svg class="guide-icon"
                             viewBox="-2 -2 28 28"
                             fill="none"
                             stroke="#589b69"
                             stroke-width="1.65"
                             stroke-linecap="round"
                             stroke-linejoin="round"
                             aria-hidden="true">

                            <path d="M12 20 3 11
                                     C-1 4 8 0 12 6
                                     c4-6 13-2 9 5l-2 2
                                     M15 14h4v3h3v4h-3v3h-4v-3h-3v-4h3z"/>

                        </svg>

                        <span class="ng-card-text">

                            <strong>健康保険の加入</strong>

                            <small>国民健康保険の申請方法</small>

                        </span>

                        <span class="ng-arrow"></span>

                    </button>

                </div>

            </section>


            <%-- =====================================
                 6. 행정 절차
            ====================================== --%>

            <section id="admin"
                     class="ng-section">

                <div class="ng-heading">

                    <h2>
                        <c:out value="${region}"/>の行政手続き
                    </h2>

                </div>


                <div class="ng-grid">


                    <%-- 전입 신고 --%>

                    <button type="submit"
                            name="topic"
                            value="move"
                            class="ng-card purple">

                        <svg class="guide-icon"
                             viewBox="0 0 24 24"
                             fill="none"
                             stroke="#8b7cb7"
                             stroke-width="1.65"
                             stroke-linecap="round"
                             stroke-linejoin="round"
                             aria-hidden="true">

                            <rect x="2"
                                  y="5"
                                  width="20"
                                  height="14"
                                  rx="2"/>

                            <circle cx="8"
                                    cy="10"
                                    r="2"/>

                            <path d="M4 16c0-5 8-5 8 0H4
                                     m10-6h5m-5 5h5"/>

                        </svg>

                        <span class="ng-card-text">

                            <strong>転入届</strong>

                            <small>住所変更の手続き</small>

                        </span>

                        <span class="ng-arrow"></span>

                    </button>


                    <%-- 재류카드 --%>

                    <button type="submit"
                            name="topic"
                            value="residence"
                            class="ng-card blue">

                        <svg class="guide-icon"
                             viewBox="0 0 24 24"
                             fill="none"
                             stroke="#388fb5"
                             stroke-width="1.65"
                             stroke-linecap="round"
                             stroke-linejoin="round"
                             aria-hidden="true">

                            <rect x="2"
                                  y="5"
                                  width="20"
                                  height="14"
                                  rx="2"/>

                            <circle cx="8"
                                    cy="10"
                                    r="2"/>

                            <path d="M4 16c0-5 8-5 8 0H4
                                     m10-6h5m-5 5h5"/>

                        </svg>

                        <span class="ng-card-text">

                            <strong>在留カード</strong>

                            <small>発行・更新の手続き</small>

                        </span>

                        <span class="ng-arrow"></span>

                    </button>


                    <%-- 마이넘버 --%>

                    <button type="submit"
                            name="topic"
                            value="number"
                            class="ng-card pink">

                        <svg class="guide-icon"
                             viewBox="0 0 24 24"
                             fill="none"
                             stroke="#c77594"
                             stroke-width="1.65"
                             stroke-linecap="round"
                             stroke-linejoin="round"
                             aria-hidden="true">

                            <rect x="2"
                                  y="5"
                                  width="20"
                                  height="14"
                                  rx="2"/>

                            <path d="M5 10h14
                                     M5 15h5m4 0h5"/>

                        </svg>

                        <span class="ng-card-text">

                            <strong>マイナンバー</strong>

                            <small>取得方法と利用案内</small>

                        </span>

                        <span class="ng-arrow"></span>

                    </button>


                    <%-- 행정기관 안내 --%>

                    <button type="submit"
                            name="topic"
                            value="office"
                            class="ng-card yellow">

                        <svg class="guide-icon"
                             viewBox="-2 -2 28 28"
                             fill="none"
                             stroke="#b68b3e"
                             stroke-width="1.65"
                             stroke-linecap="round"
                             stroke-linejoin="round"
                             aria-hidden="true">

                            <path d="M2 8 12 2l10 6H2Z
                                     m2 13h16
                                     M2 23h20
                                     M6 9v12m6-12v12m6-12v12"/>

                        </svg>

                        <span class="ng-card-text">

                            <strong>行政窓口の案内</strong>

                            <small>所在地・受付時間・主な窓口</small>

                        </span>

                        <span class="ng-arrow"></span>

                    </button>

                </div>

            </section>


            <%-- =====================================
                 7. 하단 체크리스트 및 지역 정보
            ====================================== --%>

            <div class="ng-bottom">


                <%-- 체크리스트 --%>

                <button type="submit"
                        id="check"
                        name="topic"
                        value="check"
                        class="ng-card blue">

                    <svg class="guide-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="#388fb5"
                         stroke-width="1.65"
                         stroke-linecap="round"
                         stroke-linejoin="round"
                         aria-hidden="true">

                        <rect x="4"
                              y="4"
                              width="16"
                              height="18"
                              rx="2"/>

                        <rect x="8"
                              y="2"
                              width="8"
                              height="4"
                              rx="2"
                              fill="white"/>

                        <path d="m7 11 2 2 4-4
                                 m1 3h3
                                 m-10 5 2 2 4-4
                                 m1 3h3"/>

                    </svg>

                    <span class="ng-card-text">

                        <strong>チェックリスト</strong>

                        <small>
                            日本での定着に向けた準備を
                            <br>
                            段階ごとに確認できます。
                        </small>

                    </span>

                    <span class="ng-arrow"></span>

                </button>


                <%-- 지역 정보 --%>

                <button type="submit"
                        id="local"
                        name="topic"
                        value="local"
                        class="ng-card purple">

                    <svg class="guide-icon"
                         viewBox="-2 -2 28 28"
                         fill="none"
                         stroke="#8b7cb7"
                         stroke-width="1.65"
                         stroke-linecap="round"
                         stroke-linejoin="round"
                         aria-hidden="true">

                        <path d="m2 10 6-2 8 3 6-2v12l-6 2-8-3-6 2z"
                              stroke="#488b79"/>

                        <path d="M12 16s-6-6-6-10a6 6 0 0 1 12 0c0 4-6 10-6 10Z"
                              fill="#f4f1fc"/>

                        <circle cx="12"
                                cy="6"
                                r="2"/>

                    </svg>

                    <span class="ng-card-text">

                        <strong>
                            地域情報（<c:out value="${region}"/>）
                        </strong>

                        <small>
                            <c:out value="${region}"/>の基本情報・生活環境・
                            <br>
                            便利な施設をまとめて確認できます。
                        </small>

                    </span>

                    <span class="ng-arrow"></span>

                </button>

            </div>

        </form>

    </main>


    <%-- 공통 푸터 --%>

    <jsp:include page="/common_footer.jsp" />

</body>

</html>