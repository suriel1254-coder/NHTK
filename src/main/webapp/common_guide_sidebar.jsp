<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<%-- ========================================
     1. 사이드바 기본 변수 설정
======================================== --%>



<c:set var="sidebarRegionKey"
       value="${empty requestScope.localRegionKey ? (empty param.region ? 'tokyo' : param.region) : requestScope.localRegionKey}"/>

<c:set var="sidebarTopic"
       value="${empty param.topic ? 'home' : param.topic}"/>

<c:set var="sidebarRegion"
       value="${empty requestScope.sidebarRegion
                ? '東京都'
                : requestScope.sidebarRegion}"/>

<c:set var="sidebarOffice"
       value="${empty requestScope.sidebarOffice
                ? '行政窓口の案内'
                : requestScope.sidebarOffice}"/>

<c:url var="sidebarLocalUrl" value="/guide_detail.jsp"><c:param name="topic" value="local"/><c:param name="region" value="${sidebarRegionKey}"/></c:url>

<c:set var="sidebarDetailPath"
       value="${empty requestScope.sidebarDetailPath
                ? '/guide_detail.jsp'
                : requestScope.sidebarDetailPath}"/>


<%-- ========================================
     2. 공통 사이드바
======================================== --%>

<aside class="nd-side">

    <%-- 현재 선택된 지역 --%>

    <div class="side-region">

        <svg class="guide-icon"
             viewBox="0 0 24 24"
             fill="none"
             stroke="#529fc7"
             stroke-width="1.7"
             aria-hidden="true">

            <path d="M12 22S4 14 4 9a8 8 0 1 1 16 0c0 5-8 13-8 13Z"/>
            <circle cx="12" cy="9" r="3"/>

        </svg>

        <div>
            <small>選択中の地域</small>

            <strong>
                <c:out value="${sidebarRegion}"/>
            </strong>
        </div>

    </div>


    <%-- ========================================
         3. 정착 가이드 (전국 공통)
    ======================================== --%>

    <details class="side-group"
             ${sidebarTopic ne 'move'
               and sidebarTopic ne 'residence'
               and sidebarTopic ne 'number'
               and sidebarTopic ne 'office'
               ? 'open' : ''}>

        <summary class="side-parent">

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

            <strong>定着ガイド</strong>

        </summary>

        <div class="side-caption">
            <c:out value="${sidebarRegion}"/>共通
        </div>

        <div class="side-children">


            <%-- 3-1. 집 구하기 --%>

            <c:url var="sidebarTopicUrl"
                   value="${sidebarDetailPath}">

                <c:param name="topic" value="home"/>

                <c:param name="region" value="${sidebarRegionKey}"/>

            </c:url>

            <a class="nd-link ${sidebarTopic eq 'home' ? 'active' : ''}"
               href="${sidebarTopicUrl}">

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

                住まい探し
                <span>›</span>

            </a>


            <%-- 3-2. 통신 계약 --%>

            <c:url var="sidebarTopicUrl"
                   value="${sidebarDetailPath}">

                <c:param name="topic" value="phone"/>

                <c:param name="region" value="${sidebarRegionKey}"/>

            </c:url>

            <a class="nd-link ${sidebarTopic eq 'phone' ? 'active' : ''}"
               href="${sidebarTopicUrl}">

                <svg class="guide-icon"
                     viewBox="0 0 24 24"
                     fill="none"
                     stroke="#b68b3e"
                     stroke-width="1.65"
                     stroke-linecap="round"
                     stroke-linejoin="round"
                     aria-hidden="true">

                    <rect x="6" y="2"
                          width="12" height="20"
                          rx="2"/>

                    <path d="M10 5h4m-3 14h2"/>

                </svg>

                通信の契約
                <span>›</span>

            </a>


            <%-- 3-3. 은행 계좌 개설 --%>

            <c:url var="sidebarTopicUrl"
                   value="${sidebarDetailPath}">

                <c:param name="topic" value="bank"/>

                <c:param name="region" value="${sidebarRegionKey}"/>

            </c:url>

            <a class="nd-link ${sidebarTopic eq 'bank' ? 'active' : ''}"
               href="${sidebarTopicUrl}">

                <svg class="guide-icon"
                     viewBox="0 0 24 24"
                     fill="none"
                     stroke="#388fb5"
                     stroke-width="1.65"
                     stroke-linecap="round"
                     stroke-linejoin="round"
                     aria-hidden="true">

                    <rect x="2" y="4"
                          width="20" height="16"
                          rx="3"/>

                    <path d="M2 9h20
                             M5 14h5m-5 3h3"/>

                    <circle cx="17" cy="15" r="2"/>

                </svg>

                銀行口座の開設
                <span>›</span>

            </a>


            <%-- 3-4. 건강보험 가입 --%>

            <c:url var="sidebarTopicUrl"
                   value="${sidebarDetailPath}">

                <c:param name="topic" value="insurance"/>

                <c:param name="region" value="${sidebarRegionKey}"/>

            </c:url>

            <a class="nd-link ${sidebarTopic eq 'insurance' ? 'active' : ''}"
               href="${sidebarTopicUrl}">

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

                健康保険の加入
                <span>›</span>

            </a>

        </div>

    </details>


    <%-- ========================================
         4. 행정 절차 (지역별)
    ======================================== --%>

    <details class="side-group"
             ${sidebarTopic eq 'move'
               or sidebarTopic eq 'residence'
               or sidebarTopic eq 'number'
               or sidebarTopic eq 'office'
               ? 'open' : ''}>

        <summary class="side-parent">

            <svg class="guide-icon"
                 viewBox="0 0 24 24"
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

            <strong>行政手続き</strong>

        </summary>

        <div class="side-caption">
            <c:out value="${sidebarRegion}"/>
        </div>

        <div class="side-children">


            <%-- 4-1. 전입 신고 --%>

            <c:url var="sidebarTopicUrl"
                   value="${sidebarDetailPath}">

                <c:param name="topic" value="move"/>

                <c:param name="region" value="${sidebarRegionKey}"/>

            </c:url>

            <a class="nd-link ${sidebarTopic eq 'move' ? 'active' : ''}"
               href="${sidebarTopicUrl}">

                <svg class="guide-icon"
                     viewBox="0 0 24 24"
                     fill="none"
                     stroke="#8b7cb7"
                     stroke-width="1.65"
                     stroke-linecap="round"
                     stroke-linejoin="round"
                     aria-hidden="true">

                    <rect x="2" y="5"
                          width="20" height="14"
                          rx="2"/>

                    <circle cx="8" cy="10" r="2"/>

                    <path d="M4 16c0-5 8-5 8 0H4
                             m10-6h5m-5 5h5"/>

                </svg>

                転入届
                <span>›</span>

            </a>


            <%-- 4-2. 재류카드 --%>

            <c:url var="sidebarTopicUrl"
                   value="${sidebarDetailPath}">

                <c:param name="topic" value="residence"/>

                <c:param name="region" value="${sidebarRegionKey}"/>

            </c:url>

            <a class="nd-link ${sidebarTopic eq 'residence' ? 'active' : ''}"
               href="${sidebarTopicUrl}">

                <svg class="guide-icon"
                     viewBox="0 0 24 24"
                     fill="none"
                     stroke="#388fb5"
                     stroke-width="1.65"
                     stroke-linecap="round"
                     stroke-linejoin="round"
                     aria-hidden="true">

                    <rect x="2" y="5"
                          width="20" height="14"
                          rx="2"/>

                    <circle cx="8" cy="10" r="2"/>

                    <path d="M4 16c0-5 8-5 8 0H4
                             m10-6h5m-5 5h5"/>

                </svg>

                在留カード
                <span>›</span>

            </a>


            <%-- 4-3. 마이넘버 --%>

            <c:url var="sidebarTopicUrl"
                   value="${sidebarDetailPath}">

                <c:param name="topic" value="number"/>

                <c:param name="region" value="${sidebarRegionKey}"/>

            </c:url>

            <a class="nd-link ${sidebarTopic eq 'number' ? 'active' : ''}"
               href="${sidebarTopicUrl}">

                <svg class="guide-icon"
                     viewBox="0 0 24 24"
                     fill="none"
                     stroke="#c77594"
                     stroke-width="1.65"
                     stroke-linecap="round"
                     stroke-linejoin="round"
                     aria-hidden="true">

                    <rect x="2" y="5"
                          width="20" height="14"
                          rx="2"/>

                    <path d="M5 10h14
                             M5 15h5m4 0h5"/>

                </svg>

                マイナンバー
                <span>›</span>

            </a>


            <%-- 4-4. 지역 관공서 안내 --%>

            <c:url var="sidebarTopicUrl"
                   value="${sidebarDetailPath}">

                <c:param name="topic" value="office"/>

                <c:param name="region" value="${sidebarRegionKey}"/>

            </c:url>

            <a class="nd-link ${sidebarTopic eq 'office' ? 'active' : ''}"
               href="${sidebarTopicUrl}">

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

                <c:out value="${sidebarOffice}"/>
                <span>›</span>

            </a>

        </div>

    </details>


    <%-- ========================================
         5. 관련 가이드
    ======================================== --%>

    <h3>関連ガイド</h3>


    <%-- 5-1. 체크리스트 --%>

    <c:url var="checkUrl"
           value="${sidebarDetailPath}">

        <c:param name="topic" value="check"/>

        <c:param name="region" value="${sidebarRegionKey}"/>

    </c:url>

    <a class="nd-link related ${sidebarTopic eq 'check' ? 'active' : ''}"
       href="${checkUrl}">

        チェックリスト
        <span>›</span>

    </a>


    <%-- 5-2. 지역 정보 --%>

    <a class="nd-link related ${sidebarTopic eq 'local' ? 'active' : ''}"
       href="<c:out value='${sidebarLocalUrl}'/>">

        地域情報
        <span>›</span>

    </a>

</aside>
