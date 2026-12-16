<%@ page pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>


<%-- Servlet 경로 설정 --%>

<c:url var="headerAction" value="/Index" />

<c:url var="headerCost" value="/Cost" />

<c:url var="headerCommunity" value="/Community" />

<c:url var="headerLogin" value="/Member" />


<%-- 헤더 로고 이미지 --%>

<c:url var="headerLogoImage"
       value="/images/nhtk_index_design.png" />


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


			<%-- 로그인 화면 이동 --%>
			
			<button class="header-button login-link"
			        type="submit"
			        formaction="${headerLogin}"
			        formmethod="post"
			        name="t_gubun"
			        value="loginPage">
			
			    ログイン
			
			</button>


        </form>

    </nav>

</header>