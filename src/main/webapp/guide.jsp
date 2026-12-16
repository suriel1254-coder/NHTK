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
    <jsp:include page="/common_header.jsp" />
    <jsp:include page="/WEB-INF/guide_data/load_local.jsp"/>
    <c:set var="regionKey" value="${localRegionKey}"/>
    <c:set var="region" value="${localRegionName}"/>
    <main class="ng">
        <div class="ng-crumb"><a href="<c:url value='/index'/>">HOME</a> / 定着ガイド / ${region}</div>
        <section class="ng-hero">
            <div>
                <h1>${region}</h1>
                <h2>定着ガイドと行政手続きのご案内</h2>
                <p>${region}での生活と定着に必要な手続きや<br>行政情報を、まとめて確認できます。</p>
            </div>
            <c:choose>
                <c:when test="${not empty localData.image}"><img class="ng-photo" src="<c:url value='${localData.image}'/>" alt="${region}の風景"></c:when>
                <c:otherwise><div class="ng-photo" style="display:grid;place-items:center;background:#edf4fa;min-height:120px;">${region} · 写真準備中</div></c:otherwise>
            </c:choose>
        </section>
        <c:url var="tabSettleUrl" value="/guide_detail.jsp">
            <c:param name="topic" value="home"/>
            <c:param name="region" value="${regionKey}"/>
        </c:url>
        <c:url var="tabAdminUrl" value="/guide_detail.jsp">
            <c:param name="topic" value="move"/>
            <c:param name="region" value="${regionKey}"/>
        </c:url>
        <c:url var="tabCheckUrl" value="/guide_detail.jsp">
            <c:param name="topic" value="check"/>
            <c:param name="region" value="${regionKey}"/>
        </c:url>
        <c:url var="tabLocalUrl" value="/guide_detail.jsp">
            <c:param name="topic" value="local"/>
            <c:param name="region" value="${regionKey}"/>
        </c:url>
        <nav class="ng-tabs">
            <a href="${tabSettleUrl}"><svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 11 12 3l9 8M5 10v11h5v-7h4v7h5V10M16 5V3h3v5"/></svg>定着ガイド</a>
            <a href="${tabAdminUrl}"><svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 22V8h5V2h8v6h5v14H3Zm7 0v-5h4v5M6 11v2m0 3v2m6-12v2m0 3v2m6-2v2m0 3v2"/></svg>行政手続き</a>
            <a href="${tabCheckUrl}"><svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="4" y="4" width="16" height="18" rx="2"/><rect x="8" y="2" width="8" height="4" rx="2" fill="white"/><path d="m7 11 2 2 4-4m1 3h3m-10 5 2 2 4-4m1 3h3"/></svg>チェックリスト</a>
            <a href="${tabLocalUrl}"><svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"/><path d="M12 11v6m0-10h.01"/></svg>地域情報</a>
        </nav>
        <section id="settle" class="ng-section">
            <div class="ng-heading"><h2>定着ガイド</h2></div>
            <div class="ng-grid">
            <c:url var="topicUrl" value="/guide_detail.jsp">
                <c:param name="topic" value="home"/>
                <c:param name="region" value="${regionKey}"/>
            </c:url>
            <a class="ng-card pink" href="${topicUrl}">
                <svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="#c77594" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 11 12 3l9 8M5 10v11h5v-7h4v7h5V10M16 5V3h3v5"/></svg>
                <div><strong>住まい探し</strong><small>賃貸契約・初期費用の案内</small></div><span class="ng-arrow">›</span>
            </a>
            <c:url var="topicUrl" value="/guide_detail.jsp">
                <c:param name="topic" value="phone"/>
                <c:param name="region" value="${regionKey}"/>
            </c:url>
            <a class="ng-card yellow" href="${topicUrl}">
                <svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="#b68b3e" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="6" y="2" width="12" height="20" rx="2"/><path d="M10 5h4m-3 14h2"/></svg>
                <div><strong>通信の契約</strong><small>携帯電話・インターネット</small></div><span class="ng-arrow">›</span>
            </a>
            <c:url var="topicUrl" value="/guide_detail.jsp">
                <c:param name="topic" value="bank"/>
                <c:param name="region" value="${regionKey}"/>
            </c:url>
            <a class="ng-card blue" href="${topicUrl}">
                <svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="#388fb5" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="2" y="4" width="20" height="16" rx="3"/><path d="M2 9h20M5 14h5m-5 3h3"/><circle cx="17" cy="15" r="2"/></svg>
                <div><strong>銀行口座の開設</strong><small>口座開設の手順と必要書類</small></div><span class="ng-arrow">›</span>
            </a>
            <c:url var="topicUrl" value="/guide_detail.jsp">
                <c:param name="topic" value="insurance"/>
                <c:param name="region" value="${regionKey}"/>
            </c:url>
            <a class="ng-card green" href="${topicUrl}">
                <svg class=" guide-icon" viewBox="-2 -2 28 28" fill="none" stroke="#589b69" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 20 3 11C-1 4 8 0 12 6c4-6 13-2 9 5l-2 2M15 14h4v3h3v4h-3v3h-4v-3h-3v-4h3z"/></svg>
                <div><strong>健康保険の加入</strong><small>国民健康保険の申請方法</small></div><span class="ng-arrow">›</span>
            </a>
            </div>
        </section>
        <section id="admin" class="ng-section">
            <div class="ng-heading"><h2>${region}の行政手続き</h2></div>
            <div class="ng-grid">
            <c:url var="topicUrl" value="/guide_detail.jsp">
                <c:param name="topic" value="move"/>
                <c:param name="region" value="${regionKey}"/>
            </c:url>
            <a class="ng-card purple" href="${topicUrl}">
                <svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="#8b7cb7" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="2" y="5" width="20" height="14" rx="2"/><circle cx="8" cy="10" r="2"/><path d="M4 16c0-5 8-5 8 0H4m10-6h5m-5 5h5"/></svg>
                <div><strong>転入届</strong><small>住所変更の手続き</small></div><span class="ng-arrow">›</span>
            </a>
            <c:url var="topicUrl" value="/guide_detail.jsp">
                <c:param name="topic" value="residence"/>
                <c:param name="region" value="${regionKey}"/>
            </c:url>
            <a class="ng-card blue" href="${topicUrl}">
                <svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="#388fb5" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="2" y="5" width="20" height="14" rx="2"/><circle cx="8" cy="10" r="2"/><path d="M4 16c0-5 8-5 8 0H4m10-6h5m-5 5h5"/></svg>
                <div><strong>在留カード</strong><small>発行・更新の手続き</small></div><span class="ng-arrow">›</span>
            </a>
            <c:url var="topicUrl" value="/guide_detail.jsp">
                <c:param name="topic" value="number"/>
                <c:param name="region" value="${regionKey}"/>
            </c:url>
            <a class="ng-card pink" href="${topicUrl}">
                <svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="#c77594" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="2" y="5" width="20" height="14" rx="2"/><path d="M5 10h14M5 15h5m4 0h5"/></svg>
                <div><strong>マイナンバー</strong><small>取得方法と利用案内</small></div><span class="ng-arrow">›</span>
            </a>
            <c:url var="topicUrl" value="/guide_detail.jsp">
                <c:param name="topic" value="office"/>
                <c:param name="region" value="${regionKey}"/>
            </c:url>
            <a class="ng-card yellow" href="${topicUrl}">
                <svg class=" guide-icon" viewBox="-2 -2 28 28" fill="none" stroke="#b68b3e" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M2 8 12 2l10 6H2Zm2 13h16M2 23h20M6 9v12m6-12v12m6-12v12"/></svg>
                <div><strong>行政窓口の案内</strong><small>所在地・受付時間・主な窓口</small></div><span class="ng-arrow">›</span>
            </a>
            </div>
        </section>
        <div class="ng-bottom">
            <c:url var="checkUrl" value="/guide_detail.jsp"><c:param name="topic" value="check"/><c:param name="region" value="${regionKey}"/></c:url>
            <a id="check" class="ng-card blue" href="${checkUrl}"><svg class=" guide-icon" viewBox="0 0 24 24" fill="none" stroke="#388fb5" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="4" y="4" width="16" height="18" rx="2"/><rect x="8" y="2" width="8" height="4" rx="2" fill="white"/><path d="m7 11 2 2 4-4m1 3h3m-10 5 2 2 4-4m1 3h3"/></svg><div><strong>チェックリスト</strong><small>日本での定着に向けた準備を<br>段階ごとに確認できます。</small></div><span class="ng-arrow">›</span></a>
            <c:url var="localUrl" value="/guide_detail.jsp"><c:param name="topic" value="local"/><c:param name="region" value="${regionKey}"/></c:url>
            <a id="local" class="ng-card purple" href="${localUrl}"><svg class=" guide-icon" viewBox="-2 -2 28 28" fill="none" stroke="#8b7cb7" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m2 10 6-2 8 3 6-2v12l-6 2-8-3-6 2z" stroke="#488b79"/><path d="M12 16s-6-6-6-10a6 6 0 0 1 12 0c0 4-6 10-6 10Z" fill="#f4f1fc"/><circle cx="12" cy="6" r="2"/></svg><div><strong>地域情報（${region}）</strong><small>${region}の基本情報・生活環境・<br>便利な施設をまとめて確認できます。</small></div><span class="ng-arrow">›</span></a>
        </div>
    </main>
    <jsp:include page="/common_footer.jsp" />
</body>
</html>
