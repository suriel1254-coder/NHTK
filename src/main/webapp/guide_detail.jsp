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
    <link rel="stylesheet" href="<c:url value='/css/guide_detail.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/common_guide_sidebar.css'/>">
</head>
<body>
    <jsp:include page="/common_header.jsp" />
    <jsp:include page="/WEB-INF/guide_data/load_local.jsp"/>
    <c:set var="cityKey" value="${localRegionKey}"/>
    <c:set var="city" value="${localRegionName}"/>
    <c:set var="sidebarRegion" value="${localRegionName}" scope="request"/>
    <c:set var="sidebarOffice" value="行政窓口の案内" scope="request"/>
    <c:set var="topic" value="${empty param.topic ? 'home' : param.topic}"/>
    
	<%-- Servlet 이동 경로 --%>
	<c:url var="indexUrl" value="/Index"/>
	<c:url var="guideUrl" value="/Guide"/>
    <c:choose>
        <c:when test="${topic eq 'home'}"><c:set var="title" value="住まい探し"/></c:when>
        <c:when test="${topic eq 'phone'}"><c:set var="title" value="通信の契約"/></c:when>
        <c:when test="${topic eq 'bank'}"><c:set var="title" value="銀行口座の開設"/></c:when>
        <c:when test="${topic eq 'insurance'}"><c:set var="title" value="健康保険の加入"/></c:when>
        <c:when test="${topic eq 'move'}"><c:set var="title" value="転入届"/></c:when>
        <c:when test="${topic eq 'residence'}"><c:set var="title" value="在留カード"/></c:when>
        <c:when test="${topic eq 'number'}"><c:set var="title" value="マイナンバー"/></c:when>
        <c:when test="${topic eq 'office'}"><c:set var="title" value="行政窓口の案内"/></c:when>
        <c:when test="${topic eq 'check'}"><c:set var="title" value="定着チェックリスト"/></c:when>
        <c:when test="${topic eq 'local'}"><c:set var="title" value="${localRegionName}の地域情報"/></c:when>
        <c:otherwise><c:set var="title" value="ガイドが見つかりません。"/></c:otherwise>
    </c:choose>
    <main class="ng nd ${topic eq 'phone' ? 'nd-phone' : ''} ${topic eq 'bank' ? 'nd-bank' : ''} ${topic eq 'insurance' ? 'nd-insurance' : ''} ${topic eq 'move' ? 'nd-move' : ''} ${topic eq 'residence' ? 'nd-residence' : ''} ${topic eq 'number' ? 'nd-mynumber' : ''} ${topic eq 'office' ? 'nd-office' : ''} ${topic eq 'check' ? 'nd-check' : ''} ${topic eq 'local' ? 'nd-local' : ''}">
        <%-- ========================================
		     현재 위치 및 이전 페이지 이동
		======================================== --%>
		<div class="ng-crumb">
		    <%-- 메인 화면 이동 --%>
		    <form action="${indexUrl}" method="post" class="ng-crumb-form">
		        <button type="submit" class="ng-crumb-button">
		            HOME
		        </button>
		    </form>
		    <span>/</span>
		    <%-- 기존 지역의 정착 가이드로 이동 --%>
		    <form action="${guideUrl}" method="post" class="ng-crumb-form">
		        <input type="hidden" name="prefecture" value="${localRegionName}">
		        <button type="submit" class="ng-crumb-button">
		            <c:choose>
		                <c:when test="${topic eq 'move' or topic eq 'residence' or topic eq 'number' or topic eq 'office'}">
		                    行政手続き
		                </c:when>
		                <c:otherwise>
		                    定着ガイド
		                </c:otherwise>
		            </c:choose>
		        </button>
		    </form>
		    <span>/</span>
		
		    <%-- 현재 페이지 제목 --%>
		    <span>
		        <c:out value="${title}"/>
		    </span>
		</div>
        <section class="nd-hero">
            <c:if test="${topic eq 'local'}"><svg class="nd-hero-icon" viewBox="0 0 24 24" fill="none" stroke="#9781b5" stroke-width="1.6"><path d="M12 22S4 14 4 9a8 8 0 0 1 16 0c0 5-8 13-8 13Z"/><circle cx="12" cy="9" r="3"/></svg></c:if>
            <c:choose>
                <c:when test="${topic eq 'home'}"><svg class="nd-hero-icon guide-icon" viewBox="0 0 24 24" fill="none" stroke="#c77594" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 11 12 3l9 8M5 10v11h5v-7h4v7h5V10M16 5V3h3v5"/></svg></c:when>
            <c:when test="${topic eq 'phone'}">
                <svg class="nd-hero-icon guide-icon yellow" viewBox="-2 -2 28 28" fill="none" stroke="#b68b3e" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M6 2h12v20H6z M10 5h4 M11 19h2"/>
                </svg>
            </c:when>
            <c:when test="${topic eq 'bank'}">
                <svg class="nd-hero-icon guide-icon blue" viewBox="-2 -2 28 28" fill="none" stroke="#388fb5" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M2 4h20v16H2z M2 9h20 M5 14h5 M5 17h3"/>
                </svg>
            </c:when>
            <c:when test="${topic eq 'insurance'}">
                <svg class="nd-hero-icon guide-icon green" viewBox="-2 -2 28 28" fill="none" stroke="#589b69" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M12 20 3 11C-1 4 8 0 12 6c4-6 13-2 9 5l-2 2 M15 14h4v3h3v4h-3v3h-4v-3h-3v-4h3z"/>
                </svg>
            </c:when>
            <c:when test="${topic eq 'move'}">
                <svg class="nd-hero-icon guide-icon" viewBox="-2 -2 28 28" fill="none" stroke="#9781b5" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 2h10l4 4v16H5z M15 2v5h4 M8 11h8 M8 15h8 M8 19h5"/></svg>
            </c:when>
            <c:when test="${topic eq 'residence'}">
                <svg class="nd-hero-icon guide-icon blue" viewBox="-2 -2 28 28" fill="none" stroke="#388fb5" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M2 5h20v14H2z M5 15h6 M14 10h5 M14 15h5"/>
                </svg>
            </c:when>
            <c:when test="${topic eq 'number'}">
                <svg class="nd-hero-icon guide-icon pink" viewBox="-2 -2 28 28" fill="none" stroke="#c77594" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M2 5h20v14H2z M5 10h14 M5 15h5 M14 15h5"/>
                </svg>
            </c:when>
            <c:when test="${topic eq 'office'}">
                <svg class="nd-hero-icon guide-icon yellow" viewBox="-2 -2 28 28" fill="none" stroke="#b68b3e" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M2 8 12 2l10 6H2z M4 21h16 M2 23h20 M6 9v12 M12 9v12 M18 9v12"/>
                </svg>
            </c:when>
            <c:when test="${topic eq 'check'}">
                <svg class="nd-hero-icon guide-icon green" viewBox="-2 -2 28 28" fill="none" stroke="#789d69" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M4 4h16v18H4z M8 2h8v4H8z M7 11l2 2 4-4 M7 17l2 2 4-4"/>
                </svg>
            </c:when>
            </c:choose>
            <div><h1><c:out value="${title}"/></h1><c:if test="${topic eq 'local'}"><p>毎日の暮らしに役立つ地域情報。</p></c:if><c:if test="${topic eq 'home'}"><p>日本で住まいを借りる際に必要な書類や契約手続きについてご案内します。</p></c:if>
                <c:if test="${topic eq 'phone'}"><p>日本での生活に必要な携帯電話やインターネットの契約についてご案内します。</p></c:if>
                <c:if test="${topic eq 'bank'}"><p>口座開設の方法と準備する書類を紹介します。</p></c:if>
                <c:if test="${topic eq 'insurance'}"><p>${city}での生活に必要な公的医療保険と加入手続きについてご案内します。</p></c:if>
                <c:if test="${topic eq 'move'}"><p>${city}で新生活を始める際に必要な住所登録の手続きについてご案内します。</p></c:if>
                <c:if test="${topic eq 'residence'}"><p>日本での生活に必要な在留カードの取得・更新・変更手続きについてご案内します。</p></c:if>
                <c:if test="${topic eq 'number'}"><p>マイナンバー制度とマイナンバーカードの申請・受取方法についてご案内します。</p></c:if>
                <c:if test="${topic eq 'office'}"><p>${city}内の行政窓口と、手続きに応じた利用方法をご案内します。</p></c:if>
                <c:if test="${topic eq 'check'}"><p>一歩ずつ、日本での新生活へ。${city}での暮らしに必要な準備を確認しましょう。</p></c:if>
            </div>
            <c:if test="${topic eq 'home'}"><svg class="nd-housing" viewBox="0 0 380 165" aria-hidden="true"><path d="M5 151H375" stroke="#b9d6a3" stroke-width="3"/><g fill="#c0ddef"><path d="M112 49 178 12l66 37v102H112z"/><path d="M24 80h88v71H24z" fill="#9dbed7"/></g><path d="m108 50 70-40 70 40" fill="none" stroke="#8fb9d8" stroke-width="6"/><path d="M245 86 299 53l54 33v65H245z" fill="#f4e6ce"/><path d="m241 87 58-36 58 36" fill="none" stroke="#d6bb93" stroke-width="5"/><rect x="40" y="93" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="70" y="93" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="40" y="116" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="70" y="116" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="132" y="61" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="166" y="61" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="200" y="61" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="132" y="89" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="166" y="89" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="200" y="89" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="132" y="117" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="200" y="117" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="261" y="94" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="310" y="94" width="15" height="17" rx="1" fill="#f9fcff"/><rect x="261" y="119" width="15" height="17" rx="1" fill="#f9fcff"/><path d="M165 151v-24h22v24M288 151v-29h22v29" fill="#d2b795"/><path d="M12 126v25" stroke="#b9a16e" stroke-width="3"/><ellipse cx="12" cy="118" rx="12" ry="19" fill="#a8cf83"/><path d="M119 130v25" stroke="#b9a16e" stroke-width="3"/><ellipse cx="119" cy="122" rx="12" ry="19" fill="#a8cf83"/><path d="M235 130v25" stroke="#b9a16e" stroke-width="3"/><ellipse cx="235" cy="122" rx="12" ry="19" fill="#a8cf83"/><path d="M365 126v25" stroke="#b9a16e" stroke-width="3"/><ellipse cx="365" cy="118" rx="12" ry="19" fill="#a8cf83"/><g transform="translate(320 20)" fill="#f5c7d7"><ellipse cy="-7" rx="5" ry="9" transform="rotate(0)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(72)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(144)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(216)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(288)"/></g><g transform="translate(355 35)" fill="#f5c7d7"><ellipse cy="-7" rx="5" ry="9" transform="rotate(0)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(72)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(144)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(216)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(288)"/></g><g transform="translate(65 30)" fill="#f5c7d7"><ellipse cy="-7" rx="5" ry="9" transform="rotate(0)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(72)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(144)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(216)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(288)"/></g><g transform="translate(95 15)" fill="#f5c7d7"><ellipse cy="-7" rx="5" ry="9" transform="rotate(0)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(72)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(144)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(216)"/><ellipse cy="-7" rx="5" ry="9" transform="rotate(288)"/></g></svg></c:if>
            <c:if test="${topic eq 'phone'}">
                <svg class="nd-housing phone-illustration" viewBox="0 0 380 165" aria-hidden="true">
                    <ellipse cx="190" cy="145" rx="160" ry="12" fill="#f6efd9"/>
                    <circle cx="175" cy="78" r="72" fill="#fcf6e6"/>
                    <rect x="95" y="12" width="75" height="133" rx="12" fill="#a9c7d9"/>
                    <rect x="102" y="25" width="61" height="101" rx="5" fill="#edf7fc"/>
                    <rect x="121" y="17" width="23" height="3" rx="1.5" fill="#fff"/>
                    <circle cx="132" cy="135" r="4" fill="#fff"/>
                    <path d="M115 65q17-17 34 0 M121 74q11-11 22 0 M128 83q4-4 8 0" fill="none" stroke="#91b8cf" stroke-width="4" stroke-linecap="round"/>
                    <rect x="206" y="100" width="108" height="43" rx="9" fill="#e8d7a4"/>
                    <path d="M222 100V70 M298 100V70" stroke="#c3ab6c" stroke-width="5" stroke-linecap="round"/>
                    <path d="M231 49q29-27 58 0 M240 60q20-18 40 0 M251 71q9-8 18 0" fill="none" stroke="#91b8cf" stroke-width="4" stroke-linecap="round"/>
                    <g fill="#fff"><circle cx="222" cy="122" r="3"/><circle cx="234" cy="122" r="3"/><circle cx="246" cy="122" r="3"/></g>
                    <path d="M48 85h24l12 12v39H48z" fill="#f0dfb3" stroke="#d4bd83" stroke-width="2"/>
                    <rect x="55" y="108" width="22" height="20" rx="3" fill="#fff8e6"/>
                    <path d="M66 108v20 M55 118h22" stroke="#d4bd83"/>
                </svg>
            </c:if>
            <c:if test="${topic eq 'bank'}">
                <svg class="nd-housing bank-illustration" viewBox="0 0 380 165" aria-hidden="true">
                    <ellipse cx="190" cy="148" rx="155" ry="10" fill="#eaf3f8"/>
                    <circle cx="175" cy="78" r="73" fill="#edf5fa"/>
                    <path d="M45 55 155 9 265 55Z" fill="#a2c5d8"/>
                    <rect x="53" y="55" width="204" height="12" rx="3" fill="#c0d8e5"/>
                    <g fill="#a7c9db"><rect x="68" y="69" width="25" height="65" rx="3"/><rect x="116" y="69" width="25" height="65" rx="3"/><rect x="164" y="69" width="25" height="65" rx="3"/><rect x="212" y="69" width="25" height="65" rx="3"/></g>
                    <rect x="48" y="134" width="215" height="12" rx="3" fill="#91b8cf"/>
                    <rect x="225" y="91" width="112" height="65" rx="9" fill="#d7caa0" stroke="#c5b68b"/>
                    <path d="M225 109h112" stroke="#b8aa84" stroke-width="12"/>
                    <rect x="237" y="124" width="19" height="14" rx="3" fill="#f9efce"/>
                    <path d="M270 139h53" stroke="#fff" stroke-width="3"/>
                </svg>
            </c:if>
            <c:if test="${topic eq 'insurance'}">
                <svg class="nd-housing insurance-illustration" viewBox="0 0 380 165" aria-hidden="true">
                    <ellipse cx="190" cy="149" rx="155" ry="10" fill="#e6f1e7"/>
                    <circle cx="175" cy="78" r="73" fill="#edf6ed"/>
                    <path d="M115 51V32q0-9 9-9h43q9 0 9 9v19" fill="none" stroke="#91bba0" stroke-width="9"/>
                    <rect x="65" y="48" width="166" height="99" rx="13" fill="#a9cdb5" stroke="#91bba0"/>
                    <path d="M135 69h25v19h19v25h-19v19h-25v-19h-19V88h19z" fill="#fff"/>
                    <rect x="212" y="88" width="120" height="65" rx="8" fill="#f9f4df" stroke="#d5cdb0"/>
                    <circle cx="235" cy="109" r="9" fill="#9dbda6"/><path d="M220 132q15-24 30 0" fill="#9dbda6"/>
                    <path d="M261 107h56m-56 12h45m-45 12h56" stroke="#c1baa0" stroke-width="3"/>
                </svg>
            </c:if>
            <c:if test="${topic eq 'move'}">
                <svg class="nd-housing" viewBox="0 0 380 165" aria-hidden="true">
                    <ellipse cx="190" cy="151" rx="150" ry="9" fill="#eee7f7"/>
                    <circle cx="180" cy="80" r="73" fill="#f5f0fa"/>
                    <rect x="100" y="9" width="115" height="142" rx="8" fill="#fff" stroke="#bba9d3" stroke-width="3"/>
                    <rect x="125" y="30" width="65" height="11" rx="3" fill="#bba9d3"/>
                    <path d="M120 58h75 M120 76h75 M120 94h75 M120 112h55" stroke="#d9cce8" stroke-width="5" stroke-linecap="round"/>
                    <path d="M251 58C208 58 208 104 251 151C294 104 294 58 251 58Z" fill="#bba9d3"/><circle cx="251" cy="86" r="14" fill="#fff"/>
                </svg>
            </c:if>
            <c:if test="${topic eq 'residence'}">
                <svg class="nd-housing" viewBox="0 0 380 165" aria-hidden="true"><ellipse cx="190" cy="151" rx="150" ry="9" fill="#eaf3f8"/><circle cx="190" cy="80" r="75" fill="#edf5fb"/><g transform="rotate(-8 190 80)"><rect x="90" y="23" width="200" height="120" rx="10" fill="#dcece7" stroke="#92b6b5"/><rect x="90" y="23" width="200" height="27" rx="8" fill="#a4c7bf"/><text x="103" y="41" font-size="12" fill="#345f60">RESIDENCE CARD · 見本</text><rect x="229" y="60" width="48" height="65" rx="4" fill="#f7fafb"/><circle cx="253" cy="79" r="12" fill="#a8bdc9"/><path d="M234 119Q234 91 253 91Q272 91 272 119Z" fill="#a8bdc9"/><path d="M105 66h105 M105 80h85 M105 94h105 M105 108h85 M105 122h105" stroke="#a0b9bb" stroke-width="4" stroke-linecap="round"/></g></svg>
            </c:if>
            <c:if test="${topic eq 'number'}">
                <svg class="nd-housing" viewBox="0 0 380 165" aria-hidden="true"><ellipse cx="190" cy="151" rx="150" ry="9" fill="#f9e5ed"/><circle cx="190" cy="80" r="75" fill="#fcf0f5"/><g transform="rotate(-8 190 80)"><rect x="90" y="23" width="200" height="120" rx="10" fill="#f8e5ec" stroke="#d7a4b9"/><rect x="90" y="23" width="200" height="27" rx="8" fill="#e8b9ca"/><text x="103" y="41" font-size="12" fill="#956078">MY NUMBER CARD · 見本</text><rect x="104" y="60" width="48" height="65" rx="4" fill="#fff"/><circle cx="128" cy="79" r="12" fill="#c7afbd"/><path d="M109 119Q109 91 128 91Q147 91 147 119Z" fill="#c7afbd"/><path d="M168 66h105 M168 80h85 M168 94h105 M168 108h65" stroke="#d7a4b9" stroke-width="4" stroke-linecap="round"/><rect x="250" y="115" width="23" height="15" rx="3" fill="#e2c78d"/></g></svg>
            </c:if>
            <c:if test="${topic eq 'office'}">
                <svg class="nd-housing" viewBox="0 0 380 165" aria-hidden="true">
                    <circle cx="190" cy="80" r="75" fill="#fcf4df"/><ellipse cx="190" cy="151" rx="145" ry="8" fill="#eee3ca"/>
                    <g fill="#e9d8ad" stroke="#b9a16e" stroke-width="1.5"><path d="M105 145V55h25V25h48v120z M202 145V25h48v30h25v90z"/><path d="M178 145V79h24v66z"/><rect x="90" y="130" width="200" height="15" rx="3"/></g>
                    <g fill="#fdfbf4"><rect x="138" y="35" width="9" height="8" rx="1"/><rect x="138" y="49" width="9" height="8" rx="1"/><rect x="138" y="63" width="9" height="8" rx="1"/><rect x="138" y="77" width="9" height="8" rx="1"/><rect x="138" y="91" width="9" height="8" rx="1"/><rect x="138" y="105" width="9" height="8" rx="1"/><rect x="138" y="119" width="9" height="8" rx="1"/><rect x="152" y="35" width="9" height="8" rx="1"/><rect x="152" y="49" width="9" height="8" rx="1"/><rect x="152" y="63" width="9" height="8" rx="1"/><rect x="152" y="77" width="9" height="8" rx="1"/><rect x="152" y="91" width="9" height="8" rx="1"/><rect x="152" y="105" width="9" height="8" rx="1"/><rect x="152" y="119" width="9" height="8" rx="1"/><rect x="166" y="35" width="9" height="8" rx="1"/><rect x="166" y="49" width="9" height="8" rx="1"/><rect x="166" y="63" width="9" height="8" rx="1"/><rect x="166" y="77" width="9" height="8" rx="1"/><rect x="166" y="91" width="9" height="8" rx="1"/><rect x="166" y="105" width="9" height="8" rx="1"/><rect x="166" y="119" width="9" height="8" rx="1"/><rect x="208" y="35" width="9" height="8" rx="1"/><rect x="208" y="49" width="9" height="8" rx="1"/><rect x="208" y="63" width="9" height="8" rx="1"/><rect x="208" y="77" width="9" height="8" rx="1"/><rect x="208" y="91" width="9" height="8" rx="1"/><rect x="208" y="105" width="9" height="8" rx="1"/><rect x="208" y="119" width="9" height="8" rx="1"/><rect x="222" y="35" width="9" height="8" rx="1"/><rect x="222" y="49" width="9" height="8" rx="1"/><rect x="222" y="63" width="9" height="8" rx="1"/><rect x="222" y="77" width="9" height="8" rx="1"/><rect x="222" y="91" width="9" height="8" rx="1"/><rect x="222" y="105" width="9" height="8" rx="1"/><rect x="222" y="119" width="9" height="8" rx="1"/><rect x="236" y="35" width="9" height="8" rx="1"/><rect x="236" y="49" width="9" height="8" rx="1"/><rect x="236" y="63" width="9" height="8" rx="1"/><rect x="236" y="77" width="9" height="8" rx="1"/><rect x="236" y="91" width="9" height="8" rx="1"/><rect x="236" y="105" width="9" height="8" rx="1"/><rect x="236" y="119" width="9" height="8" rx="1"/></g><path d="M70 145h240" stroke="#b9a16e" stroke-width="2"/>
                </svg>
            </c:if>
        </section>
        <div class="nd-layout">
            <jsp:include page="/common_guide_sidebar.jsp">
                <jsp:param name="region" value="${cityKey}"/>
                <jsp:param name="topic" value="${topic}"/>
            </jsp:include>
            <article>
                <c:choose>
                    <c:when test="${topic eq 'home'}">
                        <jsp:include page="/guide_parts/home.jsp"/>
                    </c:when>
                    <c:when test="${topic eq 'phone'}">
                        <jsp:include page="/guide_parts/phone.jsp"/>
                    </c:when>
                    <c:when test="${topic eq 'bank'}">
                        <jsp:include page="/guide_parts/bank.jsp"/>
                    </c:when>
                    <c:when test="${topic eq 'insurance'}">
                        <jsp:include page="/guide_parts/insurance.jsp"/>
                    </c:when>
                    <c:when test="${topic eq 'move'}">
                        <jsp:include page="/guide_parts/move.jsp"/>
                    </c:when>
                    <c:when test="${topic eq 'residence'}">
                        <jsp:include page="/guide_parts/residence.jsp"/>
                    </c:when>
                    <c:when test="${topic eq 'number'}">
                        <jsp:include page="/guide_parts/number.jsp"/>
                    </c:when>
                    <c:when test="${topic eq 'office'}">
                        <jsp:include page="/guide_parts/office.jsp"/>
                    </c:when>
                    <c:when test="${topic eq 'check'}">
                        <jsp:include page="/guide_parts/check.jsp"/>
                    </c:when>
                    <c:when test="${topic eq 'local'}"><jsp:include page="/guide_parts/local.jsp"/></c:when>
                    <c:otherwise><p>詳細情報は準備中です。</p></c:otherwise>
                </c:choose>
            </article>
        </div>
    </main>
    <jsp:include page="/common_footer.jsp" />
</body>
</html>
