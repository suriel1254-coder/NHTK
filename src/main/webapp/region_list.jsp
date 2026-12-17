<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:url var="regionUrl" value="/Region" />
<c:url var="guideUrl" value="/Guide" />
<c:url var="indexUrl" value="/Index" />

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>NHTK | 地域ガイド</title>
    <link rel="stylesheet" href="<c:url value='/css/common_header.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/common_footer.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/region_list.css'/>">
</head>
<body class="rl-page">
    <jsp:include page="/common_header.jsp" />

    <main class="rl-main">
        <div class="rl-container">
            <nav class="rl-breadcrumb" aria-label="パンくずリスト">
                <form method="post" action="${indexUrl}">
                    <button type="submit">ホーム</button>
                </form>
                <span aria-hidden="true">›</span>
                <span aria-current="page">地域ガイド</span>
            </nav>

            <div class="rl-intro">
                <h1>地域ガイド</h1>
                <p>日本全国47都道府県から、あなたの暮らす地域を探しましょう。</p>
            </div>

            <div class="rl-grid">
                <c:forEach var="area" items="${areas}">
                    <section class="rl-card rl-${area.key}" aria-labelledby="rl-title-${area.key}">
                        <c:url var="regionImage" value="/images/region_${area.key}.jpg" />
                        <div class="rl-photo">
                            <img src="${regionImage}" alt="" loading="lazy" width="320" height="220">
                        </div>
                        <div class="rl-content">
                            <div class="rl-card-heading">
                                <h2 id="rl-title-${area.key}"><c:out value="${area.name}" /></h2>
                                <form method="post" action="${regionUrl}">
                                    <button class="rl-region-link" type="submit" name="region" value="${area.key}">
                                        地方紹介 <span aria-hidden="true">›</span>
                                    </button>
                                </form>
                            </div>
                            <form class="rl-prefectures" method="post" action="${guideUrl}">
                                <c:forEach var="prefecture" items="${area.prefectures}">
                                    <button type="submit" name="prefecture" value="<c:out value='${prefecture}'/>">
                                        <c:out value="${prefecture}" />
                                        <span aria-hidden="true">›</span>
                                    </button>
                                </c:forEach>
                            </form>
                        </div>
                    </section>
                </c:forEach>
            </div>
        </div>
    </main>

    <jsp:include page="/common_footer.jsp" />
</body>
</html>
