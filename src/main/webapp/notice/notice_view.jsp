<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title><c:out value="${t_dto.title}"/> | NHTK</title>

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/notice_view.css' />">
	<link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/community_font.css">
</head>

<body>

<jsp:include page="/common_header.jsp" />

<main class="notice-view">

    <!-- 아이콘 정의 -->

    <svg class="icon-definitions"
         width="0"
         height="0"
         aria-hidden="true"
         focusable="false">

        <defs>

            <!-- 뒤로가기 -->

            <symbol id="notice-back" viewBox="0 0 24 24">

                <path d="M20 12H4"/>
                <path d="M11 5L4 12L11 19"/>

            </symbol>


            <!-- 확성기 -->

            <symbol id="notice-megaphone"
                    viewBox="0 0 24 24">

                <path d="M4 9h4l11-5v15L8 14H4
                         a2 2 0 0 1-2-2v-1
                         a2 2 0 0 1 2-2Z"/>

                <path d="M8 9v5m-3 0 2 6h3l-2-6m14-5v5"/>

            </symbol>


            <!-- 작성자 -->

            <symbol id="notice-user" viewBox="0 0 24 24">

                <circle cx="12" cy="7" r="4"/>

                <path d="M4 21v-2a6 6 0 0 1 6-6h4
                         a6 6 0 0 1 6 6v2"/>

            </symbol>


            <!-- 조회수 -->

            <symbol id="notice-eye" viewBox="0 0 24 24">

                <path d="M2 12s3.5-7 10-7
                         10 7 10 7-3.5 7-10 7
                         S2 12 2 12Z"/>

                <circle cx="12" cy="12" r="3"/>

            </symbol>


            <!-- 안내 -->

            <symbol id="notice-info" viewBox="0 0 24 24">

                <circle cx="12" cy="12" r="9"/>

                <path d="M12 11v6"/>

                <path d="M12 7v.3"/>

            </symbol>

        </defs>

    </svg>


    <!-- 목록으로 돌아가기 -->

    <div class="back-area">

        <a class="back-button"
           href="<c:url value='/community' />">

            <svg class="icon" aria-hidden="true">
                <use href="#notice-back"/>
            </svg>

            一覧に戻る

        </a>

    </div>


    <!-- 공지사항 상세 -->

    <article class="notice-article">

        <div class="notice-heading">

            <!-- 공지사항 배지 -->

            <div class="notice-badge">

                <svg class="icon" aria-hidden="true">
                    <use href="#notice-megaphone"/>
                </svg>

                お知らせ

            </div>


            <!-- 실제 게시글 제목 -->

            <h1 class="notice-title">

                <c:out value="${t_dto.title}"/>

            </h1>


            <!-- 작성자 / 작성일 / 조회수 -->

            <div class="notice-meta">

                <!-- 작성자 -->

                <span class="notice-writer">

                    <svg class="icon" aria-hidden="true">
                        <use href="#notice-user"/>
                    </svg>

                    <c:choose>

                        <c:when test="${t_dto.memberId eq 'admin'}">
                            管理者
                        </c:when>

                        <c:otherwise>
                            <c:out value="${t_dto.memberId}"/>
                        </c:otherwise>

                    </c:choose>

                </span>

                <span class="meta-dot">・</span>


                <!-- 작성일 -->

                <span class="notice-date">

                    <c:out value="${t_dto.regDate}"/>

                </span>

                <span class="meta-dot">・</span>


                <!-- 실제 조회수 -->

                <span class="notice-hit">

                    <svg class="icon" aria-hidden="true">
                        <use href="#notice-eye"/>
                    </svg>

                    閲覧

                    <c:out value="${t_dto.hit}" default="0"/>

                </span>

            </div>

        </div>


        <!-- 게시글 본문 -->

        <section class="notice-content">

            <!-- DB에 저장된 실제 본문 -->

            <p style="white-space: pre-wrap; overflow-wrap: anywhere;"><c:out value="${t_dto.content}"/></p>


            <!-- 공통 이용 안내 -->

            <div class="notice-guide">

                <h2 class="guide-title">

                    <svg class="icon" aria-hidden="true">
                        <use href="#notice-info"/>
                    </svg>

                    投稿時のお願い

                </h2>

                <ul class="guide-list">

                    <li>
                        お互いに敬意を持ち、丁寧な言葉でやり取りしましょう。
                    </li>

                    <li>
                        個人情報（住所・連絡先など）は投稿しないでください。
                    </li>

                    <li>
                        宣伝・広告を目的とした投稿はご遠慮ください。
                    </li>

                </ul>

            </div>


            <!-- 운영팀 서명 -->

            <p class="notice-signature">

                NHTK 運営チーム

            </p>

        </section>

		<%-- 관리자 전용 수정 및 삭제 버튼 --%>

		<c:if test="${t_isAdmin}">
		
		    <div class="writer-buttons">
		
		        <!-- 수정 버튼 -->
		
		        <button type="button"
		                class="edit-button"
		                onclick="location.href='${pageContext.request.contextPath}/community?t_gubun=updateForm&amp;no=${t_dto.postNo}'">
		
		            <svg class="icon" viewBox="0 0 24 24">
		
		                <path d="M12 20h9"/>
		
		                <path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4Z"/>
		
		                <path d="M14 6l4 4"/>
		
		            </svg>
		
		            編集
		
		        </button>
		
		
		        <!-- 삭제 버튼 -->
		
		        <form action="${pageContext.request.contextPath}/community"
		              method="post"
		              onsubmit="return confirm('このお知らせを削除しますか？\n削除したお知らせは元に戻せません。');">
		
		            <input type="hidden"
		                   name="t_gubun"
		                   value="delete">
		
		            <input type="hidden"
		                   name="no"
		                   value="${t_dto.postNo}">
		
		            <input type="hidden"
		                   name="communityToken"
		                   value="${sessionScope.communityToken}">
		
		            <button type="submit"
		                    class="delete-button">
		
		                <svg class="icon" viewBox="0 0 24 24">
		
		                    <path d="M3 6h18"/>
		                    <path d="M9 6V4h6v2"/>
		                    <path d="M5 6l1 15h12l1-15"/>
		                    <path d="M10 10v7"/>
		                    <path d="M14 10v7"/>
		
		                </svg>
		
		                削除
		
		            </button>
		
		        </form>
		
		    </div>
		
		</c:if>

    </article>

</main>

<jsp:include page="/common_footer.jsp" />

</body>

</html>