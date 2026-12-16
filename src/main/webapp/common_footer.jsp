<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:url var="footerAction" value="/index" />
<c:url var="footerLogoImage" value="/images/nhtk_index_design.png" />
<c:set var="adminEmail" value="" />

<footer class="common-footer" aria-label="サイトフッター">
    <div class="footer-inner">

        <div class="footer-main">

            <!-- 왼쪽 로고와 슬로건 -->
            <div class="footer-brand">
                <form method="post" action="${footerAction}">
                    <button class="footer-brand-button"
                            type="submit"
                            name="menu"
                            value="home"
                            aria-label="NHTK ホーム">

                        <svg class="footer-brand-image"
                             viewBox="68 10 282 54"
                             aria-hidden="true"
                             focusable="false">
                            <image href="${footerLogoImage}"
                                   x="0"
                                   y="0"
                                   width="1592"
                                   height="988" />
                        </svg>

                    </button>
                </form>

                <p class="footer-slogan">
                    日本で暮らすための道しるべ。
                </p>
            </div>

            <!-- 운영팀, 연락처, 주소 -->
            <dl class="footer-info">
                <dt>運営チーム</dt>
                <dd>NHTK</dd>

                <dt>お問い合わせ</dt>
                <dd>
                    042-242-4412
                    <c:if test="${not empty adminEmail}">
                        <br>
                        <c:out value="${adminEmail}" />
                    </c:if>
                </dd>

                <dt>所在地</dt>
                <dd lang="ko">
                    JSL 인재개발원<br>
                    (우)12345 대전광역시 중구 계룡로 825
                    (용두동, 희영빌딩) 5층, 6층
                </dd>
            </dl>

        </div>

        <p class="footer-copyright">
            <small lang="en">© 2026 NHTK. All rights reserved.</small>
        </p>

    </div>
</footer>