<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<%@ taglib prefix="fmt"
           uri="http://java.sun.com/jsp/jstl/fmt" %>


<c:url var="indexUrl" value="/Index" />
<c:url var="regionUrl" value="/Region" />
<c:url var="detailUrl" value="/RegionDetail" />
<c:url var="simulatorUrl" value="/CostSimulator" />

<c:url var="photoUrl"
       value="/images/${regionImage}" />

<c:url var="mapUrl"
       value="/images/${regionMap}" />


<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>
        NHTK |
        ${regionName}の${detailTitle}
    </title>

    <link rel="stylesheet"
          href="https://fonts.googleapis.com/css2?family=Zen+Maru+Gothic:wght@400;500;700;900&amp;display=swap">

    <link rel="stylesheet"
          href="<c:url value='/css/index.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/region.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/region_detail.css' />">

</head>


<body class="region-body">


<jsp:include page="/common_header.jsp" />


<main class="rd-page rd-${detailCategory}
             region-${regionCode}">

    <div class="rd-container">


        <%-- 현재 위치 --%>

        <nav class="rd-breadcrumb">

            <form method="post" action="${indexUrl}">

                <button type="submit">HOME</button>

            </form>

            <span>/</span>

            <form method="post"
                  action="${indexUrl}#region-map">

                <button type="submit">地域ガイド</button>

            </form>

            <span>/</span>

            <form method="post" action="${regionUrl}">

                <input type="hidden"
                       name="region"
                       value="${regionCode}">

                <button type="submit">
                    ${regionName}
                </button>

            </form>

            <span>/</span>

            <span>${detailTitle}</span>

        </nav>


        <%-- 상단 소개 --%>

        <section class="rd-hero">

            <div>

                <div class="rd-english">

                    <span class="rd-point"></span>

                    ${detailEnglish}

                </div>

                <h1>
                    ${regionName}の<br>
                    ${detailTitle}
                </h1>

                <p>${detailDescription}</p>

            </div>


            <div class="rd-visual">

                <img class="rd-photo"
                     src="${photoUrl}"
                     alt="${regionName}の風景">

                <div class="rd-map">

                    <svg viewBox="${mapViewBox}"
                         preserveAspectRatio="xMaxYMax meet"
                         role="img"
                         aria-label="${regionName}の地図">

                        <image href="${mapUrl}"
                               width="1536"
                               height="1024" />

                    </svg>

                </div>

            </div>

        </section>


        <%-- 세 가지 상세 페이지 이동 --%>

        <form class="rd-tabs"
              action="${detailUrl}"
              method="post">

            <input type="hidden"
                   name="region"
                   value="${regionCode}">


            <button type="submit"
                    name="category"
                    value="rent"
                    class="rd-tab rent-tab
                    ${detailCategory eq 'rent' ? 'active' : ''}">

                <svg viewBox="0 0 24 24"
                     aria-hidden="true">

                    <path d="M2 11L12 3L22 11
                             M5 9V21H10V15H14V21H19V9"/>

                </svg>

                家賃相場

            </button>


            <button type="submit"
                    name="category"
                    value="cost"
                    class="rd-tab cost-tab
                    ${detailCategory eq 'cost' ? 'active' : ''}">

                <svg viewBox="0 0 24 24"
                     aria-hidden="true">

                    <rect x="2" y="5"
                          width="20" height="14"
                          rx="3"/>

                    <path d="M2 10H22 M6 15H10"/>

                </svg>

                平均生活費

            </button>


            <button type="submit"
                    name="category"
                    value="traffic"
                    class="rd-tab traffic-tab
                    ${detailCategory eq 'traffic' ? 'active' : ''}">

                <svg viewBox="0 0 24 24"
                     aria-hidden="true">

                    <rect x="5" y="2"
                          width="14" height="16"
                          rx="4"/>

                    <path d="M5 10H19 M8 18L5 22
                             M16 18L19 22 M8 14H9 M15 14H16"/>

                </svg>

                交通アクセス

            </button>

        </form>


        <%-- =====================================
             1. 집세 및 주거 정보
        ====================================== --%>

        <c:if test="${detailCategory eq 'rent'}">


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    都道府県別の家賃相場

                </h2>


                <div class="rd-grid">

                    <c:forEach var="item"
                               items="${detailList}">

                        <article class="rd-stat">

                            <h3>${item[0]}</h3>

                            <p>平均家賃・2023年</p>

                            <div class="rd-price">

                                <fmt:formatNumber
                                    value="${item[1]}"
                                    pattern="#,##0"/>

                                <small>円/月</small>

                            </div>

                            <div class="rd-bar">

                                <span style="width:${item[1] / 100000 * 100}%"></span>

                            </div>


                            <p>

                                全国平均との差

                                <strong>

                                    <fmt:formatNumber
                                        value="${item[1] - nationalRent}"
                                        pattern="+#,##0;-#,##0"/>

                                    円

                                </strong>

                            </p>


                            <a class="rd-link"
                               href="https://www.homes.co.jp/chintai/${item[5]}/"
                               target="_blank"
                               rel="noopener noreferrer">

                                現在の賃貸物件を探す ↗

                            </a>

                        </article>

                    </c:forEach>

                </div>


                <p class="rd-note">

                    全国平均家賃は59,656円です。
                    統計は間取りを限定していない借家の平均です。
                    実際の募集物件は地域別リンクから確認してください。

                </p>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    一人暮らしの間取り選び

                </h2>


                <div class="rd-grid">

                    <article class="rd-box pink">

                        <h3>1R</h3>

                        <p>
                            キッチンと居室が同じ空間にある間取り。
                            コンパクトな住まいを探す方に。
                        </p>

                    </article>

                    <article class="rd-box yellow">

                        <h3>1K</h3>

                        <p>
                            キッチンと居室が仕切られている間取り。
                            料理のにおいが気になる方に。
                        </p>

                    </article>

                    <article class="rd-box blue">

                        <h3>1DK</h3>

                        <p>
                            食事スペースと寝室を分けられる間取り。
                            自炊をする方に。
                        </p>

                    </article>

                    <article class="rd-box green">

                        <h3>1LDK</h3>

                        <p>
                            リビングと寝室を分けられる間取り。
                            在宅勤務をする方にも便利です。
                        </p>

                    </article>

                </div>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    ${regionName}で住まいを選ぶポイント

                </h2>


                <div class="rd-grid">

                    <c:forEach begin="0"
                               end="4"
                               step="2"
                               var="i">

                        <article class="rd-box soft">

                            <h3>${housingTips[i]}</h3>

                            <p>${housingTips[i + 1]}</p>

                        </article>

                    </c:forEach>

                </div>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    入居時に必要な費用

                </h2>


                <div class="rd-list">

                    <div>

                        <h3>敷金</h3>

                        <p>
                            家賃の未払いや退去時の精算などに
                            備えて預けるお金です。
                        </p>

                    </div>

                    <div>

                        <h3>礼金</h3>

                        <p>
                            契約時に貸主へ支払うお金です。
                            礼金のない物件もあります。
                        </p>

                    </div>

                    <div>

                        <h3>仲介手数料</h3>

                        <p>
                            不動産会社に支払う手数料です。
                            契約前に見積書を確認しましょう。
                        </p>

                    </div>

                    <div>

                        <h3>保証会社利用料</h3>

                        <p>
                            家賃保証会社を利用する場合に発生します。
                            初回費用や更新料を確認しましょう。
                        </p>

                    </div>

                    <div>

                        <h3>管理費・共益費</h3>

                        <p>
                            共用部分の管理などに必要な費用です。
                            毎月の家賃と合わせて確認しましょう。
                        </p>

                    </div>

                    <div>

                        <h3>その他の費用</h3>

                        <p>
                            火災保険、鍵交換、清掃費、
                            前家賃などを確認しましょう。
                        </p>

                    </div>

                </div>

            </section>


            <%-- 입주 초기 비용 계산기 --%>

            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    入居費用を計算する

                </h2>


                <div class="rd-calculator"
                     id="rentCalculator">

                    <div class="rd-fields">

                        <label>
                            家賃（月額）
                            <input type="number"
                                   id="rent"
                                   min="0"
                                   step="1"
                                   placeholder="円">
                        </label>

                        <label>
                            管理費・共益費（月額）
                            <input type="number"
                                   id="management"
                                   min="0"
                                   value="0">
                        </label>

                        <label>
                            敷金
                            <input type="number"
                                   id="deposit"
                                   min="0"
                                   value="0">
                        </label>

                        <label>
                            礼金
                            <input type="number"
                                   id="keyMoney"
                                   min="0"
                                   value="0">
                        </label>

                        <label>
                            仲介手数料
                            <input type="number"
                                   id="broker"
                                   min="0"
                                   value="0">
                        </label>

                        <label>
                            保証会社利用料
                            <input type="number"
                                   id="guarantee"
                                   min="0"
                                   value="0">
                        </label>

                        <label>
                            保険・鍵交換・その他
                            <input type="number"
                                   id="otherRent"
                                   min="0"
                                   value="0">
                        </label>

                        <label>
                            前家賃・日割り分
                            <input type="number"
                                   id="advanceRent"
                                   min="0"
                                   value="0">
                        </label>

                    </div>


                    <div class="rd-result"
                         aria-live="polite">

                        <p>毎月の家賃・管理費</p>

                        <strong id="monthlyRent">
                            0円
                        </strong>

                        <p>契約時に必要な費用</p>

                        <strong id="initialRent">
                            0円
                        </strong>

                    </div>


                    <p class="rd-note">

                        前家賃・日割り分には契約時に支払う
                        家賃や管理費を入力してください。
                        月額家賃は自動で初期費用に加算されません。

                    </p>

                </div>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    契約前の確認事項

                </h2>


                <div class="rd-box yellow">

                    <ul>

                        <li>外国籍の入居申込みが可能か</li>

                        <li>在留カード・パスポートなどの本人確認書類</li>

                        <li>在職証明書・収入証明書・学生証など</li>

                        <li>緊急連絡先や保証会社の利用条件</li>

                        <li>契約期間・更新料・解約予告期間</li>

                        <li>短期解約違約金や退去時の費用</li>

                        <li>インターネットの契約条件</li>

                        <li>都市ガス・プロパンガスなどの設備</li>

                    </ul>

                    <p>
                        必要書類や契約条件は物件によって異なります。
                        申込み前に不動産会社へ確認してください。
                    </p>

                </div>

            </section>


            <section class="rd-source">

                <h3>参考・公式情報</h3>

                <a href="https://www.pref.saitama.lg.jp/documents/240159/jyutyo_saitamakenbun.pdf#page=33"
                   target="_blank"
                   rel="noopener noreferrer">

                    住宅・土地統計調査 都道府県別家賃 ↗

                </a>

                <a href="https://www.mlit.go.jp/jutakukentiku/house/jutakukentiku_house_tk3_000017.html"
                   target="_blank"
                   rel="noopener noreferrer">

                    国土交通省 外国人の住まい探し ↗

                </a>

                <a href="https://www.mlit.go.jp/common/001317846.pdf"
                   target="_blank"
                   rel="noopener noreferrer">

                    집 구하기 가이드북（韓国語）↗

                </a>

                <a href="https://www.athome.co.jp/corporate/news/data/market/chintai-yachin-202611/"
                   target="_blank"
                   rel="noopener noreferrer">

                    2026年11月 主要都市の募集家賃動向 ↗

                </a>

                <small>情報確認日：${checkedDate}</small>

            </section>

        </c:if>


        <%-- =====================================
             2. 생활비 상세 페이지
        ====================================== --%>

        <c:if test="${detailCategory eq 'cost'}">


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    一人暮らしの平均生活費

                </h2>


                <div class="rd-grid">

                    <article class="rd-box blue">

                        <h3>全国・単身世帯</h3>

                        <div class="rd-price">

                            <fmt:formatNumber
                                value="${singleCost}"
                                pattern="#,##0"/>

                            <small>円/月</small>

                        </div>

                        <p>2025年平均</p>

                    </article>


                    <article class="rd-box green">

                        <h3>34歳以下・単身世帯</h3>

                        <div class="rd-price">

                            <fmt:formatNumber
                                value="${youngCost}"
                                pattern="#,##0"/>

                            <small>円/月</small>

                        </div>

                        <p>全国・2025年平均</p>

                    </article>

                </div>

                <p class="rd-note">

                    全国の単身世帯を対象とした消費支出です。
                    税金や社会保険料は消費支出に含まれません。

                </p>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    ${regionName}の物価水準

                </h2>


                <div class="rd-grid">

                    <c:forEach var="item"
                               items="${detailList}">

                        <article class="rd-stat">

                            <h3>${item[0]}</h3>

                            <div class="rd-price">

                                ${item[2]}

                            </div>

                            <p>総合物価指数</p>


                            <div class="rd-index-row">

                                <span>食料</span>

                                <strong>${item[3]}</strong>

                            </div>


                            <div class="rd-index-row">

                                <span>水道光熱費</span>

                                <strong>${item[4]}</strong>

                            </div>

                        </article>

                    </c:forEach>

                </div>


                <p class="rd-note">

                    全国平均＝100。
                    100を上回ると全国平均より物価が高く、
                    100を下回ると低いことを表します。

                </p>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    毎月の生活費の内訳

                </h2>


                <div class="rd-table-wrap">

                    <table class="rd-table">

                        <thead>

                            <tr>

                                <th>支出項目</th>

                                <th>単身世帯</th>

                                <th>34歳以下</th>

                            </tr>

                        </thead>


                        <tbody>

                            <c:forEach var="item"
                                       items="${livingCost}">

                                <tr>

                                    <td>${item[0]}</td>

                                    <td>

                                        <fmt:formatNumber
                                            value="${item[1]}"
                                            pattern="#,##0"/>

                                        円

                                    </td>

                                    <td>

                                        <fmt:formatNumber
                                            value="${item[2]}"
                                            pattern="#,##0"/>

                                        円

                                    </td>

                                </tr>

                            </c:forEach>

                        </tbody>


                        <tfoot>

                            <tr>

                                <th>合計</th>

                                <th>173,042円</th>

                                <th>177,542円</th>

                            </tr>

                        </tfoot>

                    </table>

                </div>

                <p class="rd-note">

                    統計表の端数処理により、
                    各項目の合計が総額と一致しない場合があります。

                </p>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    実際の家賃で計算する

                </h2>


                <div class="rd-calculator"
                     id="costCalculator">

                    <div class="rd-fields">

                        <label>

                            比較する世帯

                            <select id="ageType">

                                <option value="young">
                                    34歳以下・単身世帯
                                </option>

                                <option value="all">
                                    全年齢・単身世帯
                                </option>

                            </select>

                        </label>


                        <label>

                            実際の家賃・管理費

                            <input type="number"
                                   id="actualRent"
                                   min="0"
                                   placeholder="円">

                        </label>

                    </div>


                    <div class="rd-result"
                         aria-live="polite">

                        <p>毎月の生活費の目安</p>

                        <strong id="estimatedCost">
                            ―
                        </strong>

                        <p>年間の生活費の目安</p>

                        <strong id="annualCost">
                            ―
                        </strong>

                    </div>


                    <p class="rd-note">

                        全国の平均消費支出から統計上の住居費を引き、
                        入力した家賃・管理費を加えて計算しています。
                        個人の支出を予測する参考値です。

                    </p>

                </div>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    生活費を管理するポイント

                </h2>


                <div class="rd-grid">

                    <article class="rd-box pink">

                        <h3>固定費の確認</h3>

                        <p>
                            家賃、通信費、インターネット、
                            サブスクリプションなどを整理しましょう。
                        </p>

                    </article>


                    <article class="rd-box yellow">

                        <h3>季節による変動</h3>

                        <p>
                            冷暖房を使う季節は、電気・ガス・
                            灯油などの支出に余裕を持たせましょう。
                        </p>

                    </article>


                    <article class="rd-box green">

                        <h3>給与と貯金</h3>

                        <p>
                            手取り給与を基準に、
                            毎月の貯金額と予備費を決めましょう。
                        </p>

                    </article>

                </div>

            </section>


            <form action="${simulatorUrl}"
                  method="post"
                  class="rd-simulator">

                <div>

                    <h3>自分の生活費を計算しよう</h3>

                    <p>
                        収入や支出を入力して、
                        毎月の貯金可能額を確認できます。
                    </p>

                </div>

                <button type="submit">

                    生活費シミュレーション　›

                </button>

            </form>


            <section class="rd-source">

                <h3>参考・公式情報</h3>

                <a href="https://www.stat.go.jp/data/nenkan/76nenkan/pdf/22.pdf#page=15"
                   target="_blank"
                   rel="noopener noreferrer">

                    総務省統計局 単身世帯の家計調査 ↗

                </a>

                <a href="https://www.stat.go.jp/data/kouri/kouzou/pdf/g_2025.pdf"
                   target="_blank"
                   rel="noopener noreferrer">

                    消費者物価地域差指数 2025年 ↗

                </a>

                <a href="https://www.stat.go.jp/data/kakei/sokuhou/tsuki/index.html"
                   target="_blank"
                   rel="noopener noreferrer">

                    家計調査の最新結果 ↗

                </a>

                <small>情報確認日：${checkedDate}</small>

            </section>

        </c:if>


        <%-- =====================================
             3. 일상 교통 및 교통카드
        ====================================== --%>

        <c:if test="${detailCategory eq 'traffic'}">


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    ${regionName}の交通系ICカード

                </h2>


                <div class="rd-ic-summary">

                    <div class="rd-ic-card">

                        <div class="rd-ic-top">

                            <span>交通系 IC</span>

                            <span>IC</span>

                        </div>


                        <div class="rd-chip"></div>


                        <strong>${trafficData[1]}</strong>


                        <small>DAILY TRANSPORT</small>

                    </div>


                    <div class="rd-ic-info">

                        <p class="rd-area">
                            ${trafficData[0]}
                        </p>

                        <h3>${trafficData[1]}</h3>

                        <p>${trafficData[2]}</p>

                    </div>

                </div>


                <p class="rd-note">

                    地域内の代表的な交通カードを紹介しています。
                    利用できるカードは路線や事業者によって異なります。

                </p>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    ICカードの使い方

                </h2>


                <div class="rd-grid">

                    <article class="rd-box blue">

                        <span class="rd-number">01</span>

                        <h3>購入・チャージ</h3>

                        <p>${trafficData[3]}</p>

                    </article>


                    <article class="rd-box green">

                        <span class="rd-number">02</span>

                        <h3>通勤・通学定期券</h3>

                        <p>${trafficData[4]}</p>

                    </article>


                    <article class="rd-box yellow">

                        <span class="rd-number">03</span>

                        <h3>便利なサービス</h3>

                        <p>${trafficData[5]}</p>

                    </article>


                    <article class="rd-box pink">

                        <span class="rd-number">04</span>

                        <h3>利用時の注意点</h3>

                        <p>${trafficData[6]}</p>

                    </article>

                </div>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    通勤・通学定期券の準備

                </h2>


                <div class="rd-list">

                    <div>

                        <h3>01　通勤経路を決める</h3>

                        <p>
                            自宅から勤務先までの駅やバス停、
                            乗換回数、所要時間を確認しましょう。
                        </p>

                    </div>

                    <div>

                        <h3>02　会社の交通費支給条件を確認</h3>

                        <p>
                            交通費の支給上限、対象経路、
                            申請方法を勤務先に確認しましょう。
                        </p>

                    </div>

                    <div>

                        <h3>03　定期券の利用期間を選ぶ</h3>

                        <p>
                            1か月・3か月・6か月など、
                            事業者が提供する期間と料金を比較しましょう。
                        </p>

                    </div>

                    <div>

                        <h3>04　購入・更新</h3>

                        <p>
                            対応する駅の券売機や窓口、
                            公式アプリなどで手続きを行います。
                            通学定期券は学校の証明書等を確認してください。
                        </p>

                    </div>

                </div>

            </section>


            <%-- 정기권 계산기 --%>

            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    定期券と通常運賃を比較する

                </h2>


                <div class="rd-calculator"
                     id="trafficCalculator">

                    <div class="rd-fields">

                        <label>

                            片道の交通費

                            <input type="number"
                                   id="oneWay"
                                   min="0"
                                   placeholder="円">

                        </label>


                        <label>

                            月の通勤・通学日数

                            <input type="number"
                                   id="workDays"
                                   min="0"
                                   max="31"
                                   value="20">

                        </label>


                        <label>

                            1か月定期券の料金

                            <input type="number"
                                   id="passPrice"
                                   min="0"
                                   placeholder="円">

                        </label>

                    </div>


                    <div class="rd-result"
                         aria-live="polite">

                        <p>通常運賃での月額</p>

                        <strong id="normalFare">
                            ―
                        </strong>

                        <p>定期券との差額</p>

                        <strong id="fareDifference">
                            ―
                        </strong>

                        <div id="fareAdvice"></div>

                        <div id="fareDays"></div>

                    </div>


                    <p class="rd-note">

                        1日に1往復する場合の比較です。
                        会社からの交通費支給、ポイント、
                        特別な割引などは計算に含まれません。

                    </p>

                </div>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    ICカードを紛失した場合

                </h2>


                <div class="rd-box yellow">

                    <ul>

                        <li>
                            発行会社や駅の窓口へ早めに連絡する。
                        </li>

                        <li>
                            記名式カードや定期券の再発行条件を確認する。
                        </li>

                        <li>
                            本人確認書類や手数料を確認する。
                        </li>

                        <li>
                            無記名カードは再発行できない場合があるため、
                            購入時に確認する。
                        </li>

                        <li>
                            モバイル版の場合は端末紛失時の
                            利用停止手続きを確認する。
                        </li>

                    </ul>

                </div>

            </section>


            <section class="rd-section">

                <h2 class="rd-heading">

                    <span class="rd-point"></span>

                    住まいを決める前に

                </h2>


                <div class="rd-grid">

                    <article class="rd-box blue">

                        <h3>通勤時間</h3>

                        <p>
                            自宅から駅までの徒歩時間を含め、
                            実際の出勤時間帯で確認しましょう。
                        </p>

                    </article>


                    <article class="rd-box pink">

                        <h3>始発・終電</h3>

                        <p>
                            残業や夜勤がある場合は、
                            帰宅できる交通手段を確認しましょう。
                        </p>

                    </article>


                    <article class="rd-box green">

                        <h3>自転車・自動車</h3>

                        <p>
                            駐輪場や駐車場の有無、
                            月額料金や維持費を確認しましょう。
                        </p>

                    </article>

                </div>

            </section>


            <section class="rd-source">

                <h3>交通機関・公式情報</h3>

                <a href="${trafficData[8]}"
                   target="_blank"
                   rel="noopener noreferrer">

                    ${trafficData[7]} ↗

                </a>

                <a href="${trafficData[10]}"
                   target="_blank"
                   rel="noopener noreferrer">

                    ${trafficData[9]} ↗

                </a>

                <small>情報確認日：${checkedDate}</small>

            </section>

        </c:if>


        <%-- 기존 지역 페이지 복귀 --%>

        <form class="rd-back-form"
              action="${regionUrl}"
              method="post">

            <input type="hidden"
                   name="region"
                   value="${regionCode}">

            <button type="submit"
                    class="rd-back">

                ‹　${regionName}のページに戻る

            </button>

        </form>


    </div>


    <div class="region-scenery">

        <jsp:include page="/home_scenery.jsp" />

    </div>


</main>


<jsp:include page="/common_footer.jsp" />


<%-- =====================================
     실시간 계산 기능
====================================== --%>

<script>

(function () {

    "use strict";


    function element(id) {

        return document.getElementById(id);

    }


    function amount(id) {

        var input = element(id);

        if (!input || input.value === "") {
            return 0;
        }

        var value = Number(input.value);

        if (!Number.isFinite(value) || value < 0) {
            return 0;
        }

        return value;
    }


    function yen(value) {

        return Math.round(value)
                   .toLocaleString("ja-JP") + "円";

    }


    function bindCalculator(id, calculate) {

        var container = element(id);

        if (!container) {
            return;
        }

        container.addEventListener(
            "input",
            calculate
        );

        container.addEventListener(
            "change",
            calculate
        );

        calculate();
    }


    // =====================================
    // 집세 및 초기비용
    // =====================================

    bindCalculator("rentCalculator", function () {

        var monthly =

            amount("rent")
            + amount("management");


        var initial =

            amount("deposit")
            + amount("keyMoney")
            + amount("broker")
            + amount("guarantee")
            + amount("otherRent")
            + amount("advanceRent");


        element("monthlyRent").textContent =
                yen(monthly);

        element("initialRent").textContent =
                yen(initial);

    });


    // =====================================
    // 실제 월세 반영 생활비
    // =====================================

    bindCalculator("costCalculator", function () {

        if (element("actualRent").value === ""
                || !element("actualRent").checkValidity()) {

            element("estimatedCost").textContent = "―";

            element("annualCost").textContent = "―";

            return;
        }


        var actualRent = amount("actualRent");

        var type = element("ageType").value;

        var result;


        if (type === "young") {

            result = 177542 - 35060 + actualRent;

        } else {

            result = 173042 - 21667 + actualRent;
        }


        element("estimatedCost").textContent =
                yen(result);

        element("annualCost").textContent =
                yen(result * 12);

    });


    // =====================================
    // 교통 정기권 비교
    // =====================================

    bindCalculator("trafficCalculator", function () {

        var fare = amount("oneWay");

        var days = amount("workDays");

        var pass = amount("passPrice");


        if (fare <= 0
                || element("passPrice").value === ""
                || element("workDays").value === ""
                || !element("oneWay").checkValidity()
                || !element("passPrice").checkValidity()
                || !element("workDays").checkValidity()) {

            element("normalFare").textContent = "―";

            element("fareDifference").textContent = "―";

            element("fareAdvice").textContent = "";

            element("fareDays").textContent = "";

            return;
        }


        var normal = fare * 2 * days;

        var difference = normal - pass;

        var limit = Math.floor(pass / (fare * 2)) + 1;


        element("normalFare").textContent =
                yen(normal);

        element("fareDifference").textContent =
                yen(Math.abs(difference));


        if (difference > 0) {

            element("fareAdvice").textContent =
                "定期券の方がお得です。";

        } else if (difference < 0) {

            element("fareAdvice").textContent =
                "通常運賃の方がお得です。";

        } else {

            element("fareAdvice").textContent =
                "同じ金額です。";
        }


        if (limit > 31) {

            element("fareDays").textContent =
                "1日1往復の場合、31日以内では定期券の方が安くなりません。";

        } else {

            element("fareDays").textContent =
                "月" + limit
                + "日以上の利用で定期券の方が安くなります。";
        }

    });

})();

</script>

</body>
</html>