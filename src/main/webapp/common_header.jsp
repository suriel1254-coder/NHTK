<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%-- Servlet 경로 설정 --%>

<c:url var="headerAction" value="/Index" />
<c:url var="headerCost" value="/CostServlet" />
<c:url var="headerCommunity" value="/Community" />
<c:url var="headerLogin" value="/Member" />

<%-- 헤더 로고 이미지 --%>

<c:url var="headerLogoImage" value="/images/nhtk_index_design.png" />

<%-- 로그인 및 로그아웃 메시지 표시 --%>

<c:if test="${not empty sessionScope.memberMessage}">

    <div id="memberMessage" hidden>
        <c:out value="${sessionScope.memberMessage}" />
    </div>

    <script>
        window.addEventListener("DOMContentLoaded", function() {
            var messageElement = document.getElementById("memberMessage");

            if (messageElement) {
                alert(messageElement.textContent.trim());
            }
        });
    </script>

    <%-- 메시지를 표시한 후 세션에서 제거 --%>

    <c:remove var="memberMessage" scope="session" />

</c:if>


<header class="site-header">

    <%-- 둥근 NHTK 로고와 비행기 --%>

    <form class="header-brand-form"
          method="post"
          action="${headerAction}">

        <button class="header-brand-button"
                type="submit"
                aria-label="NHTK ホーム">

            <svg class="header-brand-image"
                 viewBox="68 10 282 54"
                 aria-hidden="true"
                 focusable="false">

                <image href="${headerLogoImage}"
                       x="0"
                       y="0"
                       width="1592"
                       height="988" />

            </svg>

        </button>

    </form>


    <%-- 메인 메뉴 --%>

    <nav aria-label="メインメニュー">

        <form class="header-menu"
              method="post"
              action="${headerAction}">


            <%-- 지역 가이드 --%>

            <button class="header-button"
                    type="submit"
                    formaction="${headerAction}#region-map">
                地域ガイド
            </button>


            <%-- 생활비 --%>

            <button class="header-button"
                    type="submit"
                    formaction="${headerCost}">
                生活費
            </button>


            <%-- 커뮤니티 --%>

            <button class="header-button"
                    type="submit"
                    formaction="${headerCommunity}">
                コミュニティー
            </button>


            <%-- 로그인 상태에 따른 사용자 정보 표시 --%>

            <c:choose>

                <%-- 로그인 상태 --%>

                <c:when test="${not empty sessionScope.sessionId}">

                    <%-- 로그인한 사용자 이름 --%>

                    <span class="header-user-name">
                        ${sessionScope.sessionName} 様
                    </span>


                    <%-- 로그아웃 처리 --%>

                    <button class="header-button login-link"
                            type="submit"
                            formaction="${headerLogin}"
                            formmethod="post"
                            name="t_gubun"
                            value="logout">
                        ログアウト
                    </button>

                </c:when>


                <%-- 로그아웃 상태 --%>

                <c:otherwise>

                    <%-- 로그인 화면 이동 --%>

                    <button class="header-button login-link"
                            type="submit"
                            formaction="${headerLogin}"
                            formmethod="post"
                            name="t_gubun"
                            value="loginPage">
                        ログイン
                    </button>

                </c:otherwise>

            </c:choose>


        </form>

    </nav>

</header>