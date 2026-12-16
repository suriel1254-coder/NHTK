<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>


<%-- ========================================
     1. Servlet 경로 설정
======================================== --%>

<c:url var="sidebarGuideDetailUrl"
       value="/GuideDetail" />


<%-- ========================================
     2. 선택한 지역 설정
======================================== --%>

<c:set var="sidebarRegionKey"
       value="${requestScope.localRegionKey}" />

<c:if test="${empty sidebarRegionKey}">

    <c:set var="sidebarRegionKey"
           value="${param.region}" />

</c:if>

<c:if test="${empty sidebarRegionKey}">

    <c:set var="sidebarRegionKey"
           value="tokyo" />

</c:if>


<%-- ========================================
     3. 선택한 메뉴 설정
======================================== --%>

<c:set var="sidebarTopic"
       value="${param.topic}" />

<c:if test="${empty sidebarTopic}">

    <c:set var="sidebarTopic"
           value="home" />

</c:if>


<%-- ========================================
     4. 지역 이름 설정
======================================== --%>

<c:set var="sidebarRegion"
       value="${requestScope.sidebarRegion}" />

<c:if test="${empty sidebarRegion}">

    <c:set var="sidebarRegion"
           value="${requestScope.localRegionName}" />

</c:if>

<c:if test="${empty sidebarRegion}">

    <c:set var="sidebarRegion"
           value="東京都" />

</c:if>


<%-- ========================================
     5. 행정기관 이름 설정
======================================== --%>

<c:set var="sidebarOffice"
       value="${requestScope.sidebarOffice}" />

<c:if test="${empty sidebarOffice}">

    <c:set var="sidebarOffice"
           value="行政窓口の案内" />

</c:if>


<%-- ========================================
     6. 행정 메뉴 선택 여부
======================================== --%>

<c:set var="adminMenu"
       value="${sidebarTopic eq 'move'
                or sidebarTopic eq 'residence'
                or sidebarTopic eq 'number'
                or sidebarTopic eq 'office'}" />


<%-- ========================================
     7. 선택된 메뉴 CSS 설정
======================================== --%>

<c:set var="homeClass" value="" />
<c:set var="phoneClass" value="" />
<c:set var="bankClass" value="" />
<c:set var="insuranceClass" value="" />

<c:set var="moveClass" value="" />
<c:set var="residenceClass" value="" />
<c:set var="numberClass" value="" />
<c:set var="officeClass" value="" />

<c:set var="checkClass" value="" />
<c:set var="localClass" value="" />


<c:choose>

    <c:when test="${sidebarTopic eq 'home'}">

        <c:set var="homeClass" value="active" />

    </c:when>

    <c:when test="${sidebarTopic eq 'phone'}">

        <c:set var="phoneClass" value="active" />

    </c:when>

    <c:when test="${sidebarTopic eq 'bank'}">

        <c:set var="bankClass" value="active" />

    </c:when>

    <c:when test="${sidebarTopic eq 'insurance'}">

        <c:set var="insuranceClass" value="active" />

    </c:when>

    <c:when test="${sidebarTopic eq 'move'}">

        <c:set var="moveClass" value="active" />

    </c:when>

    <c:when test="${sidebarTopic eq 'residence'}">

        <c:set var="residenceClass" value="active" />

    </c:when>

    <c:when test="${sidebarTopic eq 'number'}">

        <c:set var="numberClass" value="active" />

    </c:when>

    <c:when test="${sidebarTopic eq 'office'}">

        <c:set var="officeClass" value="active" />

    </c:when>

    <c:when test="${sidebarTopic eq 'check'}">

        <c:set var="checkClass" value="active" />

    </c:when>

    <c:when test="${sidebarTopic eq 'local'}">

        <c:set var="localClass" value="active" />

    </c:when>

</c:choose>


<%-- ========================================
     8. 정착 가이드 메뉴
======================================== --%>

<c:set var="settleMenuContent">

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
                     M16 5V3h3v5">
            </path>

        </svg>

        <strong>定着ガイド</strong>

    </summary>


    <div class="side-caption">

        <c:out value="${sidebarRegion}" />共通

    </div>


    <div class="side-children">


        <%-- 집 구하기 --%>

        <button type="submit"
                name="topic"
                value="home"
                class="nd-link ${homeClass}">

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
                         M16 5V3h3v5">
                </path>

            </svg>

            住まい探し

            <span>›</span>

        </button>


        <%-- 통신 계약 --%>

        <button type="submit"
                name="topic"
                value="phone"
                class="nd-link ${phoneClass}">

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
                      rx="2">
                </rect>

                <path d="M10 5h4m-3 14h2">
                </path>

            </svg>

            通信の契約

            <span>›</span>

        </button>


        <%-- 은행 계좌 개설 --%>

        <button type="submit"
                name="topic"
                value="bank"
                class="nd-link ${bankClass}">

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
                      rx="3">
                </rect>

                <path d="M2 9h20
                         M5 14h5m-5 3h3">
                </path>

                <circle cx="17"
                        cy="15"
                        r="2">
                </circle>

            </svg>

            銀行口座の開設

            <span>›</span>

        </button>


        <%-- 건강보험 가입 --%>

        <button type="submit"
                name="topic"
                value="insurance"
                class="nd-link ${insuranceClass}">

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
                         M15 14h4v3h3v4h-3v3h-4v-3h-3v-4h3z">
                </path>

            </svg>

            健康保険の加入

            <span>›</span>

        </button>

    </div>

</c:set>


<%-- ========================================
     9. 행정 절차 메뉴
======================================== --%>

<c:set var="adminMenuContent">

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
                     M6 9v12m6-12v12m6-12v12">
            </path>

        </svg>

        <strong>行政手続き</strong>

    </summary>


    <div class="side-caption">

        <c:out value="${sidebarRegion}" />

    </div>


    <div class="side-children">


        <%-- 전입 신고 --%>

        <button type="submit"
                name="topic"
                value="move"
                class="nd-link ${moveClass}">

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
                      rx="2">
                </rect>

                <circle cx="8"
                        cy="10"
                        r="2">
                </circle>

                <path d="M4 16c0-5 8-5 8 0H4
                         m10-6h5m-5 5h5">
                </path>

            </svg>

            転入届

            <span>›</span>

        </button>


        <%-- 재류카드 --%>

        <button type="submit"
                name="topic"
                value="residence"
                class="nd-link ${residenceClass}">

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
                      rx="2">
                </rect>

                <circle cx="8"
                        cy="10"
                        r="2">
                </circle>

                <path d="M4 16c0-5 8-5 8 0H4
                         m10-6h5m-5 5h5">
                </path>

            </svg>

            在留カード

            <span>›</span>

        </button>


        <%-- 마이넘버 --%>

        <button type="submit"
                name="topic"
                value="number"
                class="nd-link ${numberClass}">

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
                      rx="2">
                </rect>

                <path d="M5 10h14
                         M5 15h5m4 0h5">
                </path>

            </svg>

            マイナンバー

            <span>›</span>

        </button>


        <%-- 행정기관 안내 --%>

        <button type="submit"
                name="topic"
                value="office"
                class="nd-link ${officeClass}">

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
                         M6 9v12m6-12v12m6-12v12">
                </path>

            </svg>

            <c:out value="${sidebarOffice}" />

            <span>›</span>

        </button>

    </div>

</c:set>


<%-- ========================================
     10. 사이드바 실제 화면 출력
======================================== --%>

<aside class="nd-side">

    <form action="${sidebarGuideDetailUrl}"
          method="post"
          class="ng-sidebar-form"
          accept-charset="UTF-8">


        <%-- 현재 선택한 지역 유지 --%>

        <input type="hidden"
               name="region"
               value="<c:out value='${sidebarRegionKey}'/>">


        <%-- ========================================
             현재 지역 표시
        ======================================== --%>

        <div class="side-region">

            <svg class="guide-icon"
                 viewBox="0 0 24 24"
                 fill="none"
                 stroke="#529fc7"
                 stroke-width="1.7"
                 aria-hidden="true">

                <path d="M12 22S4 14 4 9
                         a8 8 0 1 1 16 0
                         c0 5-8 13-8 13Z">
                </path>

                <circle cx="12"
                        cy="9"
                        r="3">
                </circle>

            </svg>

            <div>

                <small>選択中の地域</small>

                <strong>

                    <c:out value="${sidebarRegion}" />

                </strong>

            </div>

        </div>


        <%-- ========================================
             정착 가이드 열기 및 닫기
        ======================================== --%>

        <c:choose>

            <c:when test="${adminMenu}">

                <details class="side-group">

                    ${settleMenuContent}

                </details>

            </c:when>

            <c:otherwise>

                <details class="side-group"
                         open="open">

                    ${settleMenuContent}

                </details>

            </c:otherwise>

        </c:choose>


        <%-- ========================================
             행정 절차 열기 및 닫기
        ======================================== --%>

        <c:choose>

            <c:when test="${adminMenu}">

                <details class="side-group"
                         open="open">

                    ${adminMenuContent}

                </details>

            </c:when>

            <c:otherwise>

                <details class="side-group">

                    ${adminMenuContent}

                </details>

            </c:otherwise>

        </c:choose>


        <%-- ========================================
             관련 가이드
        ======================================== --%>

        <h3>関連ガイド</h3>


        <%-- 체크리스트 --%>

        <button type="submit"
                name="topic"
                value="check"
                class="nd-link related ${checkClass}">

            チェックリスト

            <span>›</span>

        </button>


        <%-- 지역 정보 --%>

        <button type="submit"
                name="topic"
                value="local"
                class="nd-link related ${localClass}">

            地域情報

            <span>›</span>

        </button>

    </form>

</aside>