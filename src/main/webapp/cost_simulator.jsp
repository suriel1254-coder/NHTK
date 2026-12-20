<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>


<c:url var="indexUrl" value="/Index" />

<c:url var="simUrl" value="/CostSimulator" />

<c:url var="memberUrl" value="/Member" />


<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>NHTK | 生活費シミュレーション</title>

    <link rel="stylesheet"
          href="https://fonts.googleapis.com/css2?family=Zen+Maru+Gothic:wght@400;500;700;900&amp;display=swap">

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css'/>">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css'/>">

    <link rel="stylesheet"
          href="<c:url value='/css/cost_simulator.css'/>">

</head>

<body class="sim-body">

    <jsp:include page="/common_header.jsp"/>


    <main class="sim-page">


        <%-- 현재 위치 --%>

        <div class="sim-breadcrumb">

            <form action="${indexUrl}" method="post">

                <button type="submit">HOME</button>

            </form>

            <span>/</span>

            <span>生活費シミュレーション</span>

        </div>


        <%-- 상단 제목 --%>

        <section class="sim-hero">

            <div class="sim-hero-icon">

                <svg viewBox="0 0 64 64"
                     fill="none"
                     stroke="currentColor"
                     stroke-width="3"
                     stroke-linecap="round"
                     stroke-linejoin="round"
                     aria-hidden="true">

                    <rect x="9" y="5"
                          width="38" height="51"
                          rx="6"
                          fill="white"/>

                    <rect x="16" y="12"
                          width="24" height="10"
                          rx="2"
                          fill="#fff2ce"/>

                    <path d="M17 30h3M28 30h3M39 30h2"/>

                    <path d="M17 39h3M28 39h3"/>

                    <path d="M17 48h3M28 48h3"/>

                    <circle cx="46" cy="45"
                            r="14"
                            fill="#ffe5a2"/>

                    <path d="M40 38l6 8 6-8M46 46v7M41 46h10M41 50h10"/>

                </svg>

            </div>

            <div>

                <h1>生活費シミュレーション</h1>

                <p>
                    日本での毎月の生活費を計算して、
                    自分に合った新生活の計画を立てましょう。
                </p>

            </div>

        </section>


        <%-- 저장 상태 --%>

        <c:choose>

            <c:when test="${simLogin}">

                <div class="sim-user">

                    <div>

                        <strong>

                            <c:out value="${sessionScope.sessionName}"/>

                            様の生活費シミュレーション

                        </strong>

                        <p>
                            保存した金額は次回ログイン時にも
                            引き継がれます。
                        </p>

                    </div>

                    <c:if test="${simSaved}">

                        <span>

                            最終保存日

                            <c:out value="${simDto.updateDate}"/>

                        </span>

                    </c:if>

                </div>

            </c:when>

            <c:otherwise>

                <div class="sim-user guest">

                    <div>

                        <strong>ゲスト利用中</strong>

                        <p>
                            ログインすると計算結果を保存できます。
                        </p>

                    </div>

                    <form action="${memberUrl}" method="post">

                        <input type="hidden"
                               name="t_gubun"
                               value="loginPage">

                        <button type="submit">
                            ログイン
                        </button>

                    </form>

                </div>

            </c:otherwise>

        </c:choose>


        <c:if test="${not empty simMessage}">

            <div class="sim-message">

                <c:out value="${simMessage}"/>

            </div>

        </c:if>


        <c:if test="${not empty simError}">

            <div class="sim-error">

                <c:out value="${simError}"/>

                <form action="${simUrl}" method="post">

                    <button type="submit">
                        最新の情報を読み込む
                    </button>

                </form>

            </div>

        </c:if>


        <c:if test="${not simUnavailable}">


            <div class="sim-layout">


                <%-- =====================================
                     왼쪽 금액 입력
                ====================================== --%>

                <form action="${simUrl}"
                      method="post"
                      id="budgetForm"
                      class="sim-form">

                    <input type="hidden"
                           name="t_gubun"
                           value="save">

                    <input type="hidden"
                           name="simToken"
                           value="${simToken}">

                    <input type="hidden"
                           name="versionNo"
                           value="${simDto.versionNo}">


                    <section class="sim-panel">

                        <h2>収入・貯金目標</h2>

                        <label class="sim-input-row">

                            <span>手取り月収</span>

                            <span class="sim-input-box">

                                <input type="number"
                                       name="income"
                                       min="0"
                                       max="999999999"
                                       step="1"
                                       value="${simDto.income}"
                                       required>

                                <span>円</span>

                            </span>

                        </label>


                        <label class="sim-input-row">

                            <span>毎月の貯金目標</span>

                            <span class="sim-input-box">

                                <input type="number"
                                       name="savingGoal"
                                       min="0"
                                       max="999999999"
                                       step="1"
                                       value="${simDto.savingGoal}"
                                       required>

                                <span>円</span>

                            </span>

                        </label>

                    </section>


                    <section class="sim-panel">

                        <h2>毎月の支出</h2>

                        <c:forEach var="item"
                                   items="${simItems}">

                            <label class="sim-input-row">

                                <span class="sim-input-label">

                                    <i style="background:${item[2]};"></i>

                                    <c:out value="${item[1]}"/>

                                </span>

                                <span class="sim-input-box">

                                    <input type="number"
                                           name="${item[0]}"
                                           min="0"
                                           max="999999999"
                                           step="1"
                                           value="${simDto[item[0]]}"
                                           required>

                                    <span>円</span>

                                </span>

                            </label>

                        </c:forEach>

                    </section>


                    <div class="sim-buttons">

                        <button type="reset"
                                class="sim-reset">

                            元に戻す

                        </button>

                        <c:if test="${simLogin}">

                            <button type="submit"
                                    class="sim-save">

                                <c:choose>

                                    <c:when test="${simSaved}">
                                        変更内容を保存
                                    </c:when>

                                    <c:otherwise>
                                        計算結果を保存
                                    </c:otherwise>

                                </c:choose>

                            </button>

                        </c:if>

                    </div>

                    <p id="editState"
                       class="sim-edit-state">
                    </p>

                </form>


                <%-- =====================================
                     오른쪽 계산 결과
                ====================================== --%>

                <div class="sim-result">


                    <section class="sim-summary">

                        <div>

                            <small>MONTHLY COST</small>

                            <h2>毎月の生活費</h2>

                            <strong id="monthly">

                                ${simDto.totalCost} 円

                            </strong>

                        </div>

                        <div class="sim-ratio">

                            <span>支出割合</span>

                            <strong id="ratio">—</strong>

                        </div>

                    </section>


                    <div class="sim-result-cards">

                        <article class="sim-mini blue">

                            <h3>年間生活費</h3>

                            <strong id="yearly">

                                ${simDto.annualCost} 円

                            </strong>

                        </article>

                        <article class="sim-mini green">

                            <h3>毎月の残高</h3>

                            <strong id="balance">

                                ${simDto.balance} 円

                            </strong>

                        </article>

                        <article class="sim-mini purple">

                            <h3>貯金後の残高</h3>

                            <strong id="free">

                                ${simDto.freeMoney} 円

                            </strong>

                        </article>

                    </div>


                    <section class="sim-panel">

                        <h2>生活費の内訳</h2>

                        <div class="sim-chart-layout">

                            <div class="sim-ring"
                                 id="ring"
                                 aria-hidden="true">

                                <div class="sim-ring-center">

                                    <span>毎月の</span>

                                    <strong>支出</strong>

                                </div>

                            </div>


                            <div class="sim-lines">

                                <c:forEach var="item"
                                           items="${simItems}">

                                    <div class="sim-line"
                                         data-color="${item[2]}">

                                        <div class="sim-line-title">

                                            <span>

                                                <c:out value="${item[1]}"/>

                                            </span>

                                            <b>0 円</b>

                                        </div>

                                        <div class="sim-bar">

                                            <i style="background:${item[2]};"></i>

                                        </div>

                                    </div>

                                </c:forEach>

                            </div>

                        </div>

                    </section>


                    <div id="budgetStatus"
                         class="sim-status"
                         role="status">

                        金額を入力してください。

                    </div>


                    <section class="sim-notice">

                        <h3>ご利用にあたって</h3>

                        <p>
                            金額はすべて日本円で入力してください。
                        </p>

                        <p>
                            年間生活費は毎月の支出を12か月分として
                            計算しています。
                        </p>

                        <p>
                            引越し費用や入居時の初期費用は
                            別途ご確認ください。
                        </p>

                    </section>

                </div>

            </div>

        </c:if>

    </main>


    <jsp:include page="/common_footer.jsp"/>

    <script src="<c:url value='/js/cost_simulator.js'/>"></script>

</body>

</html>