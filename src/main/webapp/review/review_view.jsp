<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>
        <c:out value="${t_dto.title}" default="居住レビュー" />
        | NHTK
    </title>

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/review_view.css' />">
	<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/community_font.css">
</head>

<body>

<jsp:include page="/common_header.jsp" />

<main class="review-view">

    <%-- ======================================
         SVG 아이콘 정의
    ====================================== --%>

    <svg class="icon-definitions"
         width="0"
         height="0"
         aria-hidden="true"
         focusable="false">

        <defs>

            <%-- 뒤로가기 --%>

            <symbol id="review-back" viewBox="0 0 24 24">

                <path d="M20 12H4"/>
                <path d="M11 5L4 12L11 19"/>

            </symbol>


            <%-- 책 --%>

            <symbol id="review-book" viewBox="0 0 24 24">

                <path d="M7 3h12v18H7a3 3 0 0 1-3-3V6
                         a3 3 0 0 1 3-3Z"/>

                <path d="M4 18a3 3 0 0 1 3-3h12M8 7h7M8 10h4"/>

            </symbol>


            <%-- 작성자 --%>

            <symbol id="review-user" viewBox="0 0 24 24">

                <circle cx="12" cy="7" r="4"/>

                <path d="M4 21v-2a6 6 0 0 1 6-6h4
                         a6 6 0 0 1 6 6v2"/>

            </symbol>


            <%-- 조회수 --%>

            <symbol id="review-eye" viewBox="0 0 24 24">

                <path d="M2 12s3.5-7 10-7
                         10 7 10 7-3.5 7-10 7
                         S2 12 2 12Z"/>

                <circle cx="12" cy="12" r="3"/>

            </symbol>


            <%-- 위치 --%>

            <symbol id="review-location" viewBox="0 0 24 24">

                <path d="M20 10c0 5-8 12-8 12
                         S4 15 4 10a8 8 0 1 1 16 0Z"/>

                <circle cx="12" cy="10" r="3"/>

            </symbol>


            <%-- 거주 목적 --%>

            <symbol id="review-work" viewBox="0 0 24 24">

                <rect x="3" y="7"
                      width="18" height="14" rx="2"/>

                <path d="M8 7V4h8v3M3 12h18M12 11v3"/>

            </symbol>


            <%-- 달력 --%>

            <symbol id="review-calendar" viewBox="0 0 24 24">

                <rect x="3" y="5"
                      width="18" height="16" rx="2"/>

                <path d="M7 3v4M17 3v4M3 10h18"/>

            </symbol>


            <%-- 집 --%>

            <symbol id="review-home" viewBox="0 0 24 24">

                <path d="M3 11L12 3l9 8"/>

                <path d="M5 10v11h14V10M9 21v-7h6v7"/>

            </symbol>


            <%-- 별점 --%>

            <symbol id="review-star" viewBox="0 0 24 24">

                <path d="M12 2l3.09 6.26L22 9.27
                         l-5 4.87 1.18 6.88
                         L12 17.77 5.82 21.02
                         7 14.14 2 9.27
                         l6.91-1.01L12 2Z"/>

            </symbol>


            <%-- 좋아요 --%>

            <symbol id="review-heart" viewBox="0 0 24 24">

                <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0
                         L12 5.67l-1.06-1.06
                         a5.5 5.5 0 0 0-7.78 7.78
                         L12 21.23l8.84-8.84
                         a5.5 5.5 0 0 0 0-7.78Z"/>

            </symbol>


            <%-- 저장 --%>

            <symbol id="review-bookmark" viewBox="0 0 24 24">

                <path d="M6 3h12a1 1 0 0 1 1 1v17
                         l-7-5-7 5V4a1 1 0 0 1 1-1Z"/>

            </symbol>


            <%-- 댓글 --%>

            <symbol id="review-chat" viewBox="0 0 24 24">

                <path d="M21 11.5c0 4.7-4 8.5-9 8.5
                         -1.6 0-3-.3-4.3-.9L3 21
                         l1.5-4.4A8 8 0 0 1 3 11.5
                         C3 6.8 7 3 12 3
                         s9 3.8 9 8.5Z"/>

            </symbol>

        </defs>

    </svg>


    <%-- ======================================
         목록으로 돌아가기
    ====================================== --%>

    <div class="back-area">

        <a class="back-button"
           href="<c:url value='/community' />">

            <svg class="icon" aria-hidden="true">

                <use href="#review-back"/>

            </svg>

            一覧に戻る

        </a>

    </div>


    <%-- ======================================
         게시글 존재 여부 확인
    ====================================== --%>

    <c:choose>

        <c:when test="${empty t_dto}">

            <p style="text-align:center; padding:60px 0;">

                投稿が見つかりません。

            </p>

        </c:when>


        <c:otherwise>

            <%-- ======================================
                 후기 상세페이지
            ====================================== --%>

            <article class="review-article">


                <%-- 게시글 상단 --%>

                <div class="review-heading">


                    <%-- 거주 후기 / 지역 뱃지 --%>

                    <div class="badge-area">

                        <span class="review-badge">

                            <svg class="icon" aria-hidden="true">

                                <use href="#review-book"/>

                            </svg>

                            居住レビュー

                        </span>


                        <span class="region-badge">

                            <c:out value="${t_dto.region}" />

                        </span>

                    </div>


                    <%-- 게시글 제목 --%>

                    <h1 class="review-title">

                        <c:out value="${t_dto.title}" />

                    </h1>


                    <%-- 작성자 / 작성일 / 조회수 --%>

                    <div class="review-meta">

                        <span class="review-writer">

                            <svg class="icon" aria-hidden="true">

                                <use href="#review-user"/>

                            </svg>

                            <c:out value="${t_dto.memberId}" />

                        </span>


                        <span class="meta-dot">・</span>


                        <span class="review-date">

                            <c:out value="${t_dto.regDate}" />

                        </span>


                        <span class="meta-dot">・</span>


                        <span class="review-hit">

                            <svg class="icon" aria-hidden="true">

                                <use href="#review-eye"/>

                            </svg>

                            閲覧 <c:out value="${t_dto.hit}" />

                        </span>

                    </div>

                </div>


                <%-- ======================================
                     거주 정보
                ====================================== --%>

                <section class="review-info"
                         aria-label="居住情報">


                    <%-- 지역 / 거주 목적 / 거주 기간 --%>

                    <div class="info-top">


                        <%-- 도도부현 및 세부 지역 --%>

                        <div class="info-item">

                            <svg class="icon" aria-hidden="true">

                                <use href="#review-location"/>

                            </svg>

                            <c:out value="${t_dto.prefecture}" />

                            <c:if test="${not empty t_dto.area}">

                                ・<c:out value="${t_dto.area}" />

                            </c:if>

                        </div>


                        <%-- 거주 목적 --%>

                        <div class="info-item">

                            <svg class="icon" aria-hidden="true">

                                <use href="#review-work"/>

                            </svg>

                            <c:choose>

                                <c:when test="${t_dto.purpose eq 'job'}">

                                    就職

                                </c:when>

                                <c:when test="${t_dto.purpose eq 'study'}">

                                    留学

                                </c:when>

                                <c:when test="${t_dto.purpose eq 'working'}">

                                    ワーキングホリデー

                                </c:when>

                                <c:otherwise>

                                    その他

                                </c:otherwise>

                            </c:choose>

                        </div>


                        <%-- 거주 기간 --%>

                        <div class="info-item">

                            <svg class="icon" aria-hidden="true">

                                <use href="#review-calendar"/>

                            </svg>

                            <c:out value="${t_dto.period}" />か月

                        </div>

                    </div>


                    <%-- 월세 / 월 생활비 / 별점 --%>

                    <div class="info-bottom"
                         style="display:flex; flex-wrap:wrap;
                                justify-content:space-between;
                                align-items:center; gap:15px;">


                        <%-- 월세 --%>

                        <div class="info-item">

                            <svg class="icon" aria-hidden="true">

                                <use href="#review-home"/>

                            </svg>

                            家賃

                            <fmt:formatNumber
                                value="${t_dto.rent}"
                                pattern="#,##0" />円

                        </div>


                        <%-- 생활비 --%>

                        <div class="info-item">

                            月の生活費

                            <fmt:formatNumber
                                value="${t_dto.livingCost}"
                                pattern="#,##0" />円

                        </div>


                        <%-- 별점 --%>

                        <div class="rating-area">

                            <div class="stars"
                                 role="img"
                                 aria-label="5点満点中${t_dto.rating}点">

                                <c:forEach var="i"
                                           begin="1"
                                           end="5">

                                    <c:choose>

                                        <c:when test="${i le t_dto.rating}">

                                            <svg class="icon star filled"
                                                 aria-hidden="true">

                                                <use href="#review-star"/>

                                            </svg>

                                        </c:when>


                                        <c:otherwise>

                                            <svg class="icon star empty"
                                                 aria-hidden="true">

                                                <use href="#review-star"/>

                                            </svg>

                                        </c:otherwise>

                                    </c:choose>

                                </c:forEach>

                            </div>


                            <span class="rating-score">

                                <fmt:formatNumber
                                    value="${t_dto.rating}"
                                    pattern="0.0" />

                            </span>

                        </div>

                    </div>

                </section>


                <%-- ======================================
                     첨부 사진
                     추후 사진 DB 연동 예정
                ====================================== --%>


                <%-- ======================================
                     후기 본문
                ====================================== --%>

                <section class="review-content">

                    <p style="white-space:pre-wrap; overflow-wrap:anywhere;"><c:out value="${t_dto.content}" /></p>

                </section>


                <%-- ======================================
                     좋아요 / 저장
                ====================================== --%>

			<div class="review-actions">
			
			    <!-- 좋아요 버튼 -->
			    <button type="button"
			            class="like-button"
			            id="likeButton"
			            aria-pressed="${t_isLiked}"
			            onclick="toggleLike(this)">
			
			        <svg class="icon"
			             viewBox="0 0 24 24"
			             id="likeHeart"
			             style="fill: ${t_isLiked ? '#ef646f' : 'none'};
			                    stroke: ${t_isLiked ? '#ef646f' : 'currentColor'};
			                    stroke-width: 1.7;">
			
			            <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0
			                     L12 5.67l-1.06-1.06
			                     a5.5 5.5 0 0 0-7.78 7.78
			                     l1.06 1.06L12 21.23
			                     l7.78-7.78 1.06-1.06
			                     a5.5 5.5 0 0 0 0-7.78Z"/>
			        </svg>
			
			        いいね
			
			        <span id="likeCount">
			            <c:out value="${t_likeCount}" default="0"/>
			        </span>
			
			    </button>
			
			    <!-- 저장 버튼 -->
			    <button type="button"
			            class="bookmark-button">
			
			        <svg class="icon" aria-hidden="true">
			            <use href="#review-bookmark"/>
			        </svg>
			
			        保存
			
			    </button>
			
			</div>
			<%-- 본인 게시글 수정 및 삭제 --%>

			<c:if test="${t_canDelete}">
			
			    <div class="writer-buttons">
			<c:if test="${t_isWriter}">
			        <%-- 수정 버튼 --%>
			        
			       <button type="button"
					        class="edit-button"
					        onclick="location.href='${pageContext.request.contextPath}/community?t_gubun=updateForm&amp;no=${t_dto.postNo}'">
			
			            <svg class="icon" viewBox="0 0 24 24"
			                 aria-hidden="true">
			                <path d="M12 20h9"/>
			                <path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4Z"/>
			            </svg>
			
			            編集
			
			        </button>
			</c:if>
			        <%-- 삭제 버튼 --%>
			        <%-- 게시글 삭제 --%>

					<form action="${pageContext.request.contextPath}/community"
					      method="post"
					      onsubmit="return confirm('この投稿を削除しますか？\n削除した投稿は元に戻せません。');">
					
					    <%-- 삭제 요청 --%>
					    <input type="hidden"
					           name="t_gubun"
					           value="delete">
					
					    <%-- 게시글 번호 --%>
					    <input type="hidden"
					           name="no"
					           value="${t_dto.postNo}">
					
					    <%-- 삭제 요청 토큰 --%>
					    <input type="hidden"
					           name="communityToken"
					           value="${sessionScope.communityToken}">
					
					    <button type="submit" class="delete-button">
					
					        <svg class="icon" viewBox="0 0 24 24"
					             aria-hidden="true">
					
					            <path d="M3 6h18"/>
					            <path d="M9 6V4h6v2"/>
					            <path d="M5 6l1 15h12l1-15"/>
					            <path d="M10 10v7M14 10v7"/>
					
					        </svg>
					
					        削除
					
					    </button>
					
					</form>
			
			    </div>
			
			</c:if>
            </article>


            <%-- ======================================
                 댓글 영역
            ====================================== --%>

                <!-- ====================================
         댓글 영역
    ===================================== -->

    <section class="comment-section" id="comments">

        <!-- 댓글 개수 -->

        <h2 class="comment-title">

            <svg class="icon" aria-hidden="true">
                <use href="#review-chat"/>
            </svg>

            コメント
            <c:out value="${t_commentCount}" default="0"/>

        </h2>


        <!-- 댓글 목록 -->

        <div class="comment-list">

            <c:forEach items="${t_comments}" var="comment">

                <div class="comment-item">

                    <!-- 작성자 아이콘 -->

                    <div class="comment-profile">

                        <svg class="icon" aria-hidden="true">
                            <use href="#review-user"/>
                        </svg>

                    </div>

                    <div class="comment-body">

                        <!-- 댓글 작성자 -->

                        <strong class="comment-writer">

                            <c:out value="${comment.memberId}"/>

                        </strong>

                        <!-- 댓글 내용 -->

                        <p class="comment-text"><c:out value="${comment.content}"/></p>

                        <!-- 댓글 작성일 -->

                        <span class="comment-date">

                            <c:out value="${comment.regDate}"/>

                            <c:if test="${not empty comment.updateDate}">
                                （編集済み）
                            </c:if>

                        </span>

						<%-- 관리자 전용 댓글 삭제 버튼 --%>

						<c:if test="${t_isAdmin}">
						
						    <form action="${pageContext.request.contextPath}/community"
						          method="post"
						          style="display:inline-block; margin-left:12px;"
						          onsubmit="return confirm('このコメントを削除しますか？');">
						
						        <input type="hidden"
						               name="t_gubun"
						               value="commentDelete">
						
						        <input type="hidden"
						               name="no"
						               value="${t_dto.postNo}">
						
						        <input type="hidden"
						               name="commentNo"
						               value="${comment.commentNo}">
						
						        <input type="hidden"
						               name="communityToken"
						               value="${sessionScope.communityToken}">
						
						        <button type="submit"
						                style="background:#fff0f3;
						                       color:#d75c78;
						                       border:1px solid #f2c5d0;
						                       border-radius:6px;
						                       padding:4px 10px;
						                       font-size:12px;
						                       cursor:pointer;">
						
						            削除
						
						        </button>
						
						    </form>
						
						</c:if>

                    </div>

                </div>

            </c:forEach>

        </div>


        <!-- 로그인한 회원 댓글 작성 -->

        <c:if test="${not empty t_loginId}">

            <form class="comment-form"
                  action="${pageContext.request.contextPath}/community"
                  method="post"
                  onsubmit="return checkComment(this);">

                <%-- 댓글 등록 요청 --%>

                <input type="hidden"
                       name="t_gubun"
                       value="commentWrite">

                <%-- 게시글 번호 --%>

                <input type="hidden"
                       name="no"
                       value="${t_dto.postNo}">

                <%-- 등록 요청 토큰 --%>

                <input type="hidden"
                       name="communityToken"
                       value="${sessionScope.communityToken}">

                <!-- 댓글 입력창 -->

                <div class="comment-input">

                    <svg class="icon" aria-hidden="true">
                        <use href="#review-chat"/>
                    </svg>

                    <input type="text"
                           name="comment"
                           placeholder="コメントを入力"
                           aria-label="コメントを入力"
                           maxlength="1000"
                           required>

                </div>

                <!-- 댓글 등록 버튼 -->

                <button type="submit"
                        class="comment-submit">

                    送信

                </button>

            </form>

        </c:if>


        <!-- 비로그인 회원 안내 -->

        <c:if test="${empty t_loginId}">

            <p class="comment-login-message">

                コメントを投稿するにはログインしてください。

            </p>

        </c:if>

    </section>

	    <!-- 댓글 유효성 검사 -->
	
	    <script>
	
	        function checkComment(form) {
	
	            const comment =
	                form.elements["comment"].value.trim();
	
	            // 공백 확인
	
	            if (comment === "") {
	
	                alert("コメントを入力してください。");
	
	                form.elements["comment"].focus();
	
	                return false;
	            }
	
	            // 중복 등록 방지
	
	            form.querySelector(
	                'button[type="submit"]'
	            ).disabled = true;
	
	            return true;
	        }
	
	    </script>

        </c:otherwise>

    </c:choose>

</main>

<jsp:include page="/common_footer.jsp" />
<script>

async function toggleLike(button) {

    // 로그인 여부 확인
    const isLogin = ${not empty t_loginId};

    if (!isLogin) {

        alert("ログインしてください。");

        return;
    }

    // 중복 클릭 방지
    button.disabled = true;

    try {

        const params = new URLSearchParams();

        params.append("t_gubun", "like");

        params.append("no", "${t_dto.postNo}");

        params.append(
            "communityToken",
            "${sessionScope.communityToken}"
        );

        const response = await fetch(
            "${pageContext.request.contextPath}/community",
            {
                method: "POST",
                body: params
            }
        );

        if (response.status === 403) {

            alert("ログイン状態を確認してください。");

            return;
        }

        if (!response.ok) {

            throw new Error("좋아요 처리 실패");
        }

        const data = await response.json();

        if (data.success) {

            // 좋아요 개수 변경
            document.getElementById("likeCount")
                    .textContent = data.likeCount;

            const heart =
                    document.getElementById("likeHeart");

            // 좋아요 상태 변경
            button.setAttribute(
                "aria-pressed", data.liked
            );

            if (data.liked) {

                heart.style.fill = "#ef646f";
                heart.style.stroke = "#ef646f";

            } else {

                heart.style.fill = "none";
                heart.style.stroke = "currentColor";
            }

        } else {

            alert("いいねの処理に失敗しました。");
        }

    } catch (error) {

        console.error(error);

        alert("いいねの処理に失敗しました。ページを再読み込みしてください。");

    } finally {

        button.disabled = false;
    }
}

</script>
</body>
</html>