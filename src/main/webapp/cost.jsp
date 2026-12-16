<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>生活物価 | NHTK</title>
    <link rel="stylesheet" href="<c:url value='/css/common_header.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/common_footer.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/cost.css'/>">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
</head>
<body>
    <jsp:include page="/common_header.jsp"/>
    <main id="cost" data-url="<c:url value='/CostServlet'/>">
        <div id="cost-region-data" hidden>
            <c:forEach var="dto" items="${regionArr}">
                <span data-id="${dto.regionId}" data-region="<c:out value='${dto.regionName}'/>" data-area="<c:out value='${dto.prefectureName}'/>"></span>
            </c:forEach>
        </div>
        <div class="cost-container">
            <div class="cost-breadcrumb">
                <a href="<c:url value='/index'/>">ホーム</a>
                <span>/</span>
                <span>生活物価</span>
            </div>
            <section id="cost-home">
                <div class="cost-heading">
                    <div>
                        <h1 id="cost-title"><c:out value="${area}"/>の生活物価</h1>
                        <p>地域別の生活物価を確認できます。</p>
                    </div>
                    <div class="cost-heading-icon">
                        <svg viewBox="0 0 160 150" aria-hidden="true">
                            <ellipse class="cost-ellipse" cx="80" cy="100" rx="74" ry="43"/>
                            <g class="cost-calculator">
                                <rect x="49" y="12" width="62" height="105" rx="8"/>
                                <rect x="59" y="23" width="42" height="22" rx="3"/>
                                <circle cx="62" cy="59" r="3"/>
                                <circle cx="80" cy="59" r="3"/>
                                <circle cx="98" cy="59" r="3"/>
                                <circle cx="62" cy="78" r="3"/>
                                <circle cx="80" cy="78" r="3"/>
                                <circle cx="98" cy="78" r="3"/>
                                <circle cx="62" cy="97" r="3"/>
                                <circle cx="80" cy="97" r="3"/>
                                <circle cx="98" cy="97" r="3"/>
                            </g>
                        </svg>
                    </div>
                </div>
                <div class="cost-select">
                    <select id="region" name="t_region" data-selected="<c:out value='${region}'/>" aria-label="地域"></select>
                    <select id="area" name="t_area" data-selected="<c:out value='${area}'/>" aria-label="都道府県"></select>
                </div>
                <p id="cost-region-message" class="cost-message" hidden>地域データを取得できませんでした。</p>
            </section>
            <section id="cost-summary">
                <div class="cost-section-heading">
                    <h2>生活物価の概要</h2>
                    <span id="cost-summary-month">最新の調査データ</span>
                </div>
                <div class="cost-summary-grid">
                    <div class="cost-summary-card">
                        <div class="cost-card-icon"><i class="fa-solid fa-house"></i></div>
                        <div class="cost-card-name">家賃（調査価格）</div>
                        <div class="cost-card-price" id="rent-price">— <small>円</small></div>
                        <div class="cost-card-unit" id="rent-unit">調査規格参照</div>
                    </div>
                    <div class="cost-summary-card">
                        <div class="cost-card-icon"><i class="fa-solid fa-wheat-awn"></i></div>
                        <div class="cost-card-name">お米</div>
                        <div class="cost-card-price" id="rice-price">— <small>円</small></div>
                        <div class="cost-card-unit" id="rice-unit">調査規格参照</div>
                    </div>
                    <div class="cost-summary-card">
                        <div class="cost-card-icon"><i class="fa-solid fa-bolt"></i></div>
                        <div class="cost-card-name">電気料金</div>
                        <div class="cost-card-price" id="electric-price">— <small>円</small></div>
                        <div class="cost-card-unit" id="electric-unit">調査規格参照</div>
                    </div>
                    <div class="cost-summary-card">
                        <div class="cost-card-icon"><i class="fa-solid fa-fire"></i></div>
                        <div class="cost-card-name">ガス料金</div>
                        <div class="cost-card-price" id="gas-price">— <small>円</small></div>
                        <div class="cost-card-unit" id="gas-unit">調査規格参照</div>
                    </div>
                </div>
            </section>
            <section id="cost-category">
                <div class="cost-section-heading">
                    <h2>生活物価カテゴリー</h2>
                    <span>カテゴリーを選択してください</span>
                </div>
                <div class="cost-category-grid">
                    <c:forEach var="dto" items="${categoryArr}">
                        <button type="button" class="cost-category-button" data-category="${dto.categoryId}" aria-pressed="false">
                            <span class="cost-category-icon"></span>
                            <span class="cost-category-name"><c:out value="${dto.categoryName}"/></span>
                        </button>
                    </c:forEach>
                </div>
                <c:if test="${empty categoryArr}">
                    <p class="cost-message">カテゴリーデータを取得できませんでした。</p>
                </c:if>
            </section>
            <section id="cost-list">
                <div class="cost-section-heading">
                    <h2>品目別生活物価</h2>
                    <span id="cost-category-label">すべてのカテゴリー</span>
                </div>
                <div class="cost-panel">
                    <div class="cost-filter">
                        <div class="cost-search">
                            <i class="fa-solid fa-magnifying-glass"></i>
                            <input type="search" id="cost-search" placeholder="品目名を検索" aria-label="品目名を検索">
                        </div>
                        <div class="cost-month">
                            <label for="cost-month">調査年月</label>
                            <select id="cost-month"><option value="">データ未取得</option></select>
                        </div>
                    </div>
                    <div class="cost-table-wrap">
                        <table class="cost-table">
                            <thead>
                                <tr>
                                    <th>品目</th>
                                    <th>単位</th>
                                    <th>価格</th>
                                    <th>前月比</th>
                                </tr>
                            </thead>
                            <tbody id="cost-price-body">
                                <tr class="cost-empty-row">
                                    <td colspan="4">物価データを読み込んでいます。</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div class="cost-table-bottom">
                        <span id="cost-result-count">0件の品目</span>
                        <span>表示価格：日本円（JPY）</span>
                    </div>
                </div>
            </section>
            <section id="cost-history">
                <div class="cost-section-heading">
                    <h2>月別価格推移</h2>
                    <span>価格の変動を確認できます</span>
                </div>
                <div class="cost-panel">
                    <div class="cost-chart-header">
                        <div class="cost-chart-select">
                            <label for="cost-item">品目</label>
                            <select id="cost-item"><option value="">品目を選択</option></select>
                        </div>
                        <div class="cost-period">
                            <button type="button" data-period="3">3ヶ月</button>
                            <button type="button" data-period="6" class="active">6ヶ月</button>
                            <button type="button" data-period="11">11ヶ月</button>
                        </div>
                    </div>
                    <div class="cost-chart">
                        <div class="cost-chart-unit">価格（円）</div>
                        <svg id="cost-chart-svg" viewBox="0 0 1000 280" role="img" aria-label="月別価格推移">
                            <g class="cost-chart-grid">
                                <line x1="60" y1="20" x2="980" y2="20"/>
                                <line x1="60" y1="70" x2="980" y2="70"/>
                                <line x1="60" y1="120" x2="980" y2="120"/>
                                <line x1="60" y1="170" x2="980" y2="170"/>
                                <line x1="60" y1="220" x2="980" y2="220"/>
                            </g>
                            <g class="cost-chart-axis">
                                <line x1="60" y1="20" x2="60" y2="220"/>
                                <line x1="60" y1="220" x2="980" y2="220"/>
                            </g>
                            <g id="cost-chart-data"></g>
                            <text id="cost-chart-empty" x="520" y="125" text-anchor="middle">表示するデータがありません。</text>
                        </svg>
                    </div>
                    <div class="cost-metrics">
                        <div class="cost-metric">
                            <span>平均価格</span>
                            <strong id="cost-average">— <small>円</small></strong>
                        </div>
                        <div class="cost-metric">
                            <span>最高価格</span>
                            <strong id="cost-maximum">— <small>円</small></strong>
                        </div>
                        <div class="cost-metric">
                            <span>最低価格</span>
                            <strong id="cost-minimum">— <small>円</small></strong>
                        </div>
                    </div>
                </div>
                <div class="cost-monthly-panel">
                    <h3>月別価格一覧</h3>
                    <div class="cost-table-wrap">
                        <table class="cost-table">
                            <thead>
                                <tr>
                                    <th>調査年月</th>
                                    <th>価格</th>
                                    <th>前月比</th>
                                </tr>
                            </thead>
                            <tbody id="cost-history-body">
                                <tr class="cost-empty-row">
                                    <td colspan="3">表示するデータがありません。</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div class="cost-source">
                    <span>データ出典：小売物価統計調査（都道府県庁所在市・東京都区部の調査価格）</span>
                    <a href="https://www.e-stat.go.jp/" target="_blank" rel="noopener noreferrer">政府統計の総合窓口（e-Stat）</a>
                </div>
            </section>
        </div>
        <nav class="cost-side-nav" aria-label="ページ内ナビゲーション">
            <a href="#cost-home" class="active">地域選択</a>
            <a href="#cost-summary">生活物価の概要</a>
            <a href="#cost-category">カテゴリー</a>
            <a href="#cost-list">品目別生活物価</a>
            <a href="#cost-history">月別価格推移</a>
        </nav>
    </main>
    <jsp:include page="/common_footer.jsp"/>
    <script src="<c:url value='/js/cost.js'/>"></script>
</body>
</html>