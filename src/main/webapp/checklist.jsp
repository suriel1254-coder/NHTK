<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>


<%-- Servlet 경로 --%>

<c:url var="indexUrl" value="/Index" />

<c:url var="checklistUrl" value="/Checklist" />

<c:url var="memberUrl" value="/Member" />

<c:url var="regionListUrl" value="/RegionList" />


<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>NHTK | 定着チェックリスト</title>

    <link rel="stylesheet"
          href="https://fonts.googleapis.com/css2?family=Zen+Maru+Gothic:wght@400;500;700;900&amp;display=swap">

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css'/>">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css'/>">

    <link rel="stylesheet"
          href="<c:url value='/css/checklist.css'/>">

</head>


<body class="checklist-body">

    <jsp:include page="/common_header.jsp"/>


    <main class="check-page">


        <%-- =====================================
             1. 현재 위치
        ====================================== --%>

        <div class="check-breadcrumb">

            <form action="${indexUrl}"
                  method="post">

                <button type="submit">
                    HOME
                </button>

            </form>

            <span>/</span>

            <span>定着チェックリスト</span>

        </div>


        <%-- =====================================
             2. 상단 소개
        ====================================== --%>

        <section class="check-hero">

            <div class="check-hero-icon">

                <svg viewBox="0 0 64 64"
                     fill="none"
                     stroke="currentColor"
                     stroke-width="3.5"
                     stroke-linecap="round"
                     stroke-linejoin="round"
                     aria-hidden="true">

                    <rect x="12"
                          y="10"
                          width="40"
                          height="48"
                          rx="6"
                          fill="white">
                    </rect>

                    <rect x="23"
                          y="5"
                          width="18"
                          height="10"
                          rx="4"
                          fill="#dcebd2">
                    </rect>

                    <path d="M20 27l4 4 7-8"></path>

                    <path d="M36 27h9"></path>

                    <path d="M20 42l4 4 7-8"></path>

                    <path d="M36 42h9"></path>

                </svg>

            </div>

            <div>

                <h1>定着チェックリスト</h1>

                <p>
                    一歩ずつ、日本での新生活へ。
                    韓国を出発する前から、日本に到着した後まで、
                    必要な準備を確認しましょう。
                </p>

            </div>

        </section>


        <div class="check-layout">


            <%-- =====================================
                 3. 왼쪽 사이드바
            ====================================== --%>

            <aside class="check-sidebar">

                <div class="check-route">

                    <small>出発地・目的地</small>

                    <strong>

                        韓国

                        <span>✈</span>

                        日本

                    </strong>

                </div>


                <%-- 로그인 상태 --%>

                <div class="check-user-box">

                    <c:choose>

                        <c:when test="${checkLogin}">

                            <small>ログイン中</small>

                            <strong>

                                <c:out value="${sessionScope.sessionName}"/>

                                様

                            </strong>

                            <p>アカウント保存対応</p>

                        </c:when>

                        <c:otherwise>

                            <small>ゲスト利用中</small>

                            <strong>ゲスト</strong>

                            <p>一時保存のみ</p>

                        </c:otherwise>

                    </c:choose>

                </div>


                <%-- 출국 전 --%>

                <div class="check-side-group">

                    <h3>韓国出国前</h3>

                    <c:forEach var="category"
                               items="${beforeList}">

                        <a href="#${category.id}"
                           class="check-side-link">

                            <span class="side-number ${category.color}">

                                ${category.number}

                            </span>

                            <span>

                                <c:out value="${category.shortTitle}"/>

                            </span>

                            <span class="side-count">

                                ${category.completeCount}/4

                            </span>

                        </a>

                    </c:forEach>

                </div>


                <%-- 입국 후 --%>

                <div class="check-side-group">

                    <h3>日本入国後</h3>

                    <c:forEach var="category"
                               items="${afterList}">

                        <a href="#${category.id}"
                           class="check-side-link">

                            <span class="side-number ${category.color}">

                                ${category.number}

                            </span>

                            <span>

                                <c:out value="${category.shortTitle}"/>

                            </span>

                            <span class="side-count">

                                ${category.completeCount}/4

                            </span>

                        </a>

                    </c:forEach>

                </div>


                <%-- 관련 가이드 --%>

                <div class="check-side-guide">

                    <h3>関連情報</h3>

                    <form action="${regionListUrl}"
                          method="post">

                        <button type="submit">

                            地域ガイド

                            <span>›</span>

                        </button>

                    </form>

                </div>

            </aside>


            <%-- =====================================
                 4. 오른쪽 본문
            ====================================== --%>

            <div class="check-content">


                <%-- 회원별 저장 안내 --%>

                <c:choose>

                    <c:when test="${checkLogin}">

                        <div class="check-account-notice">

                            <div>

                                <strong>

                                    <c:out value="${sessionScope.sessionName}"/>

                                    様のチェックリスト

                                </strong>

                                <p>
                                    保存した内容は次回ログイン時にも
                                    引き継がれます。
                                </p>

                            </div>

                            <span class="check-account-badge">

                                会員専用保存

                            </span>

                        </div>

                    </c:when>

                    <c:otherwise>

                        <div class="check-guest-notice">

                            <div>

                                <strong>
                                    ログインして準備状況を保存しよう！
                                </strong>

                                <p>
                                    ゲスト利用中のチェック内容は
                                    一時的に保存されます。
                                    ログイン後は会員用のリストが表示されます。
                                </p>

                            </div>

                            <form action="${memberUrl}"
                                  method="post">

                                <input type="hidden"
                                       name="t_gubun"
                                       value="loginPage">

                                <button type="submit"
                                        class="check-login-button">

                                    ログイン

                                </button>

                            </form>

                        </div>

                    </c:otherwise>

                </c:choose>


                <%-- DB 오류 안내 --%>

                <c:if test="${not empty checkError}">

                    <div class="check-error"
                         role="alert">

                        <c:out value="${checkError}"/>

                    </div>

                </c:if>


                <c:if test="${not checkUnavailable}">


                    <%-- =====================================
                         5. 전체 진행률
                    ====================================== --%>

                    <section class="check-progress"
                             id="progress">

                        <div class="progress-heading">

                            <div>

                                <h2>新生活までの準備状況</h2>

                                <p>

                                    ${completeCount}
                                    /
                                    ${totalCount}
                                    項目完了

                                </p>

                            </div>

                            <strong>${progress}%</strong>

                        </div>


                        <div class="progress-track"
                             role="progressbar"
                             aria-label="準備の進捗"
                             aria-valuemin="0"
                             aria-valuemax="100"
                             aria-valuenow="${progress}">

                            <div class="progress-fill"
                                 style="width: ${progress}%;">
                            </div>

                        </div>

                    </section>


                    <%-- 저장 결과 메시지 --%>

                    <c:if test="${not empty checkMessage}">

                        <div class="check-message"
                             role="status">

                            <c:out value="${checkMessage}"/>

                        </div>

                    </c:if>


                    <%-- 전체 완료 메시지 --%>

                    <c:if test="${progress eq 100}">

                        <div class="check-celebration">

                            すべての準備が完了しました！
                            日本での新生活を応援しています。

                        </div>

                    </c:if>


                    <%-- =====================================
                         6. 준비 과정
                    ====================================== --%>

                    <section class="check-journey">

                        <div class="journey-heading">

                            <span>START</span>

                            <span>新生活へ！</span>

                        </div>


                        <div class="journey-list">

                            <c:forEach var="category"
                                       items="${allList}">

                                <a href="#${category.id}"
                                   class="journey-step">

                                    <c:choose>

                                        <c:when test="${category.complete}">

                                            <span class="journey-circle done">

                                                ✓

                                            </span>

                                        </c:when>

                                        <c:otherwise>

                                            <span class="journey-circle ${category.color}">

                                                ${category.number}

                                            </span>

                                        </c:otherwise>

                                    </c:choose>

                                    <small>

                                        <c:out value="${category.shortTitle}"/>

                                    </small>

                                </a>

                            </c:forEach>

                        </div>


                        <p class="journey-notice">

                            ※ 道のりは準備状況を表しています。
                            手続きの順番を示すものではありません。

                        </p>

                    </section>


                    <%-- =====================================
                         7. 체크리스트 저장 FORM
                    ====================================== --%>

                    <form action="${checklistUrl}#progress"
                          method="post"
                          class="check-form">

                        <input type="hidden"
                               name="t_gubun"
                               value="save">

                        <input type="hidden"
                               name="checkToken"
                               value="${checkToken}">


                        <c:forEach var="category"
                                   items="${allList}"
                                   varStatus="status">


                            <%-- 한국 출국 전 --%>

                            <c:if test="${status.index eq 0}">

                                <div class="check-section-heading">

                                    <div>

                                        <small>BEFORE DEPARTURE</small>

                                        <h2>韓国出国前の準備</h2>

                                    </div>

                                    <span>

                                        ${beforeCount} / 16 完了

                                    </span>

                                </div>

                            </c:if>


                            <%-- 일본 입국 후 --%>

                            <c:if test="${status.index eq 4}">

                                <div class="check-section-heading arrival-heading">

                                    <div>

                                        <small>AFTER ARRIVAL</small>

                                        <h2>日本入国後の手続き</h2>

                                    </div>

                                    <span>

                                        ${afterCount} / 16 完了

                                    </span>

                                </div>

                            </c:if>


                            <%-- =====================================
                                 8. 카테고리 카드
                            ====================================== --%>

                            <article class="check-card ${category.color}"
                                     id="${category.id}">

                                <div class="check-card-top">

                                    <div class="check-card-icon">

                                        <svg viewBox="0 0 24 24"
                                             fill="none"
                                             stroke="currentColor"
                                             stroke-width="1.7"
                                             stroke-linecap="round"
                                             stroke-linejoin="round"
                                             aria-hidden="true">

                                            <c:choose>

                                                <c:when test="${category.id eq 'passport'}">

                                                    <rect x="4" y="2"
                                                          width="16" height="20"
                                                          rx="2">
                                                    </rect>

                                                    <circle cx="12"
                                                            cy="10"
                                                            r="5">
                                                    </circle>

                                                    <path d="M7 10h10M12 5v10M8 18h8">
                                                    </path>

                                                </c:when>

                                                <c:when test="${category.id eq 'flight'}">

                                                    <path d="M2 13l8-3V4a2 2 0 0 1 4 0v6l8 3v3l-8-2v5l3 2H7l3-2v-5l-8 2z">
                                                    </path>

                                                </c:when>

                                                <c:when test="${category.id eq 'house'}">

                                                    <path d="M3 11L12 3l9 8M5 10v11h5v-7h4v7h5V10">
                                                    </path>

                                                </c:when>

                                                <c:when test="${category.id eq 'document'}">

                                                    <rect x="6" y="2"
                                                          width="12" height="20"
                                                          rx="2">
                                                    </rect>

                                                    <path d="M10 5h4M11 19h2">
                                                    </path>

                                                </c:when>

                                                <c:when test="${category.id eq 'arrival'}">

                                                    <rect x="2" y="5"
                                                          width="20" height="14"
                                                          rx="2">
                                                    </rect>

                                                    <circle cx="8"
                                                            cy="10"
                                                            r="2">
                                                    </circle>

                                                    <path d="M5 16c0-4 6-4 6 0M14 10h5M14 15h5">
                                                    </path>

                                                </c:when>

                                                <c:when test="${category.id eq 'address'}">

                                                    <path d="M12 22S4 14 4 9a8 8 0 1 1 16 0c0 5-8 13-8 13Z">
                                                    </path>

                                                    <circle cx="12"
                                                            cy="9"
                                                            r="3">
                                                    </circle>

                                                </c:when>

                                                <c:when test="${category.id eq 'insurance'}">

                                                    <path d="M12 21L3 12C-2 5 7 1 12 6C17 1 26 5 21 12Z">
                                                    </path>

                                                    <path d="M12 9v7M8.5 12.5h7">
                                                    </path>

                                                </c:when>

                                                <c:otherwise>

                                                    <path d="M2 8L12 2l10 6H2ZM4 20h16M2 22h20M6 9v10M12 9v10M18 9v10">
                                                    </path>

                                                </c:otherwise>

                                            </c:choose>

                                        </svg>

                                    </div>


                                    <span class="check-card-count">

                                        ${category.completeCount} / 4

                                    </span>

                                </div>


                                <h3>

                                    <c:out value="${category.title}"/>

                                </h3>


                                <%-- 체크박스 목록 --%>

                                <div class="check-items">

                                    <c:forEach var="item"
                                               items="${category.items}">

                                        <label class="check-item">

                                            <c:choose>

                                                <c:when test="${item.complete}">

                                                    <input type="checkbox"
                                                           name="${item.key}"
                                                           value="Y"
                                                           checked="checked">

                                                </c:when>

                                                <c:otherwise>

                                                    <input type="checkbox"
                                                           name="${item.key}"
                                                           value="Y">

                                                </c:otherwise>

                                            </c:choose>

                                            <span>

                                                <c:out value="${item.text}"/>

                                            </span>

                                        </label>

                                    </c:forEach>

                                </div>


                                <%-- 상세 설명 --%>

                                <details class="check-detail">

                                    <summary>

                                        詳しいガイドを見る

                                    </summary>

                                    <p>

                                        <c:out value="${category.description}"/>

                                    </p>

                                </details>

                            </article>

                        </c:forEach>


                        <%-- =====================================
                             9. 저장 버튼
                        ====================================== --%>

                        <div class="check-actions">

                            <c:choose>

                                <c:when test="${checkLogin}">

                                    <p>
                                        チェック内容をアカウントに保存します。
                                    </p>

                                </c:when>

                                <c:otherwise>

                                    <p>
                                        ゲスト利用中は一時保存となります。
                                    </p>

                                </c:otherwise>

                            </c:choose>

                            <button type="submit"
                                    class="check-save">

                                チェック内容を保存

                            </button>

                        </div>

                    </form>


                    <%-- =====================================
                         10. 초기화
                    ====================================== --%>

                    <details class="check-reset-area">

                        <summary>

                            チェック内容をリセットする

                        </summary>

                        <form action="${checklistUrl}#progress"
                              method="post">

                            <input type="hidden"
                                   name="t_gubun"
                                   value="reset">

                            <input type="hidden"
                                   name="checkToken"
                                   value="${checkToken}">

                            <p>
                                保存したチェック内容を
                                すべて削除しますか？
                            </p>

                            <button type="submit"
                                    class="check-reset">

                                リセットする

                            </button>

                        </form>

                    </details>

                </c:if>


                <%-- =====================================
                     11. 안내사항
                ====================================== --%>

                <section class="check-notice">

                    <h3>ご利用にあたって</h3>

                    <p>
                        このチェックリストは日本での生活準備を
                        サポートするためのものです。
                    </p>

                    <p>
                        在留資格や勤務先、居住地域によって
                        必要な手続きは異なります。
                    </p>

                    <p>
                        最新の情報は各行政機関の公式サイトで
                        ご確認ください。
                    </p>

                    <p>
                        チェック後は保存ボタンを押してください。
                    </p>

                </section>

            </div>

        </div>

        </main>


    <%-- 공통 푸터 --%>

    <jsp:include page="/common_footer.jsp"/>


    <%-- 체크리스트 실시간 진행률 및 자동 저장 --%>

    <script src="<c:url value='/js/checklist.js'/>"></script>

</body>

</html>