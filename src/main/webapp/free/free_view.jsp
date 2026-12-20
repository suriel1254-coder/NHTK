<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>自由掲示板 | NHTK</title>

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/free_view.css' />">
     <link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/community_font.css">     
</head>

<body>

    <jsp:include page="/common_header.jsp" />

    <main class="free-view">

        <!-- SVG 아이콘 정의 -->
        <svg class="icon-definitions"
             width="0"
             height="0"
             aria-hidden="true"
             focusable="false">

            <defs>

                <!-- 뒤로가기 -->
                <symbol id="free-back" viewBox="0 0 24 24">
                    <path d="M20 12H4"/>
                    <path d="M11 5L4 12L11 19"/>
                </symbol>

                <!-- 말풍선 -->
                <symbol id="free-chat" viewBox="0 0 24 24">
                    <path d="M21 11.5c0 4.7-4 8.5-9 8.5
                             -1.6 0-3-.3-4.3-.9L3 21
                             l1.5-4.4A8 8 0 0 1 3 11.5
                             C3 6.8 7 3 12 3
                             s9 3.8 9 8.5Z"/>
                </symbol>

                <!-- 작성자 -->
                <symbol id="free-user" viewBox="0 0 24 24">
                    <circle cx="12" cy="7" r="4"/>
                    <path d="M4 21v-2a6 6 0 0 1 6-6h4
                             a6 6 0 0 1 6 6v2"/>
                </symbol>

                <!-- 조회수 -->
                <symbol id="free-eye" viewBox="0 0 24 24">
                    <path d="M2 12s3.5-7 10-7
                             10 7 10 7-3.5 7-10 7
                             S2 12 2 12Z"/>
                    <circle cx="12" cy="12" r="3"/>
                </symbol>

                <!-- 좋아요 -->
                <symbol id="free-heart" viewBox="0 0 24 24">
                    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0
                             L12 5.67l-1.06-1.06
                             a5.5 5.5 0 0 0-7.78 7.78
                             L12 21.23l8.84-8.84
                             a5.5 5.5 0 0 0 0-7.78Z"/>
                </symbol>

                <!-- 게시글 저장 -->
                <symbol id="free-bookmark" viewBox="0 0 24 24">
                    <path d="M6 3h12a1 1 0 0 1 1 1v17
                             l-7-5-7 5V4a1 1 0 0 1 1-1Z"/>
                </symbol>

            </defs>
        </svg>


        <!-- 목록으로 돌아가기 -->
        <div class="back-area">

            <a class="back-button"
               href="${pageContext.request.contextPath}/community">

                <svg class="icon" aria-hidden="true">
                    <use href="#free-back"/>
                </svg>

                一覧に戻る

            </a>

        </div>


        <!-- 자유게시글 상세 -->
        <article class="free-article">

		 <!-- 게시글 상단 -->
		<div class="free-heading">
		
		    <!-- 게시판 종류 / 지역 -->
		    <div class="badge-area">
		
		        <span class="free-badge">
		
		            <svg class="icon" aria-hidden="true">
		                <use href="#free-chat"/>
		            </svg>
		
		            自由掲示板
		
		        </span>
		
		        <c:if test="${not empty t_dto.region}">
		
		            <span class="region-badge">
		                <c:out value="${t_dto.region}"/>
		            </span>
		
		        </c:if>
		
		    </div>
		
		
		    <!-- 게시글 제목 -->
		    <h1 class="free-title">
		
		        <c:out value="${t_dto.title}"/>
		
		    </h1>
		
		
		    <!-- 작성자 / 작성일 / 조회수 -->
		    <div class="free-meta">
		
		        <!-- 작성자 -->
		        <span class="free-writer">
		
		            <svg class="icon" aria-hidden="true">
		                <use href="#free-user"/>
		            </svg>
		
		            <c:out value="${t_dto.memberId}"/>
		
		        </span>
		
		        <span class="meta-dot">・</span>
		
		
		        <!-- 작성일 -->
		        <span class="free-date">
		
		            <c:out value="${t_dto.regDate}"/>
		
		        </span>
		
		        <span class="meta-dot">・</span>
		
		
		        <!-- 조회수 -->
		        <span class="free-hit">
		
		            <svg class="icon" aria-hidden="true">
		                <use href="#free-eye"/>
		            </svg>
		
		            閲覧 <c:out value="${t_dto.hit}"/>
		
		        </span>
		
		    </div>
		
		</div>
		
		
		<!-- 게시글 본문 -->
		<section class="free-content">
		
		    <p style="white-space: pre-wrap; overflow-wrap: anywhere;"><c:out value="${t_dto.content}"/></p>
		
		</section>

            <!-- 좋아요 / 저장 -->
			<div class="free-actions">
			
			    <!-- 좋아요 버튼 -->
			    <button type="button"
			            class="like-button"
			            id="likeButton"
			            aria-pressed="${t_isLiked}"
			            onclick="toggleLike(this)">
			
			        <svg class="icon"
			             id="likeHeart"
			             aria-hidden="true"
			             style="fill: ${t_isLiked ? '#ef646f' : 'none'};
			                    stroke: ${t_isLiked ? '#ef646f' : 'currentColor'};">
			
			            <use href="#free-heart"/>
			
			        </svg>
			
			        いいね
			
			        <span id="likeCount">
			            <c:out value="${t_likeCount}" default="0"/>
			        </span>
			
			    </button>
			
			    <!-- 저장 버튼 -->
			    <button type="button" class="bookmark-button">
			
			        <svg class="icon" aria-hidden="true">
			            <use href="#free-bookmark"/>
			        </svg>
			
			        保存
			
			    </button>
			
			</div>

			<%-- 본인 게시글 수정 및 삭제 --%>
			
			<c:if test="${t_canDelete}">
			
			    <div class="writer-buttons">
			<c:if test="${t_isWriter}">
			        <!-- 수정 버튼 -->
			        <button type="button"
			                class="edit-button"
			                onclick="location.href='${pageContext.request.contextPath}/community?t_gubun=updateForm&no=${t_dto.postNo}'">
			
			            <svg class="icon" viewBox="0 0 24 24">
			                <path d="M12 20h9"/>
			                <path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4Z"/>
			                <path d="M14 6l4 4"/>
			            </svg>
			
			            編集
			
			        </button>
			
			</c:if>
			        <!-- 삭제 버튼 -->
			        <form action="${pageContext.request.contextPath}/community"
			              method="post"
			              onsubmit="return confirm('この投稿を削除しますか？\n削除した投稿は元に戻せません。');">
			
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
        <!-- 댓글 영역 -->
		<section class="comment-section" id="comments">
		
		    <h2 class="comment-title">
		        <svg class="icon">
		            <use href="#free-chat"></use>
		        </svg>
		
		        コメント <c:out value="${t_commentCount}" default="0"/>
		    </h2>
		
		    <!-- 실제 댓글 목록 -->
		    <div class="comment-list">
		
		        <c:forEach items="${t_comments}" var="comment">
		
		            <div class="comment-item">
		
		                <div class="comment-profile">
		                    <svg class="icon">
		                        <use href="#free-user"></use>
		                    </svg>
		                </div>
		
		                <div class="comment-body">
		
		                    <strong class="comment-writer">
		                        <c:out value="${comment.memberId}"/>
		                    </strong>
		
		                    <p class="comment-text"
		                       style="white-space: pre-wrap;"><c:out value="${comment.content}"/></p>
		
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
		
		    <!-- 댓글 작성 -->
		    <c:choose>
		
		        <c:when test="${not empty t_loginId}">
		
		            <form class="comment-form"
		                  action="${pageContext.request.contextPath}/community"
		                  method="post"
		                  onsubmit="return checkFreeComment(this);">
		
		                <input type="hidden"
		                       name="t_gubun"
		                       value="commentWrite">
		
		                <input type="hidden"
		                       name="no"
		                       value="${t_dto.postNo}">
		
		                <input type="hidden"
		                       name="communityToken"
		                       value="${sessionScope.communityToken}">
		
		                <div class="comment-input">
		
		                    <svg class="icon">
		                        <use href="#free-chat"></use>
		                    </svg>
		
		                    <input type="text"
		                           name="comment"
		                           maxlength="1000"
		                           placeholder="コメントを入力"
		                           required>
		
		                </div>
		
		                <button type="submit"
		                        class="comment-submit">
		                    送信
		                </button>
		
		            </form>
		
		        </c:when>
		
		        <c:otherwise>
		
		            <p>コメントするにはログインしてください。</p>
		
		        </c:otherwise>
		
		    </c:choose>
		
		</section>
		
		<script>
		    function checkFreeComment(form) {
		
		        const comment = form.elements["comment"];
		
		        if (comment.value.trim() === "") {
		
		            alert("コメントを入力してください。");
		
		            comment.focus();
		
		            return false;
		        }
		
		        form.querySelector("button[type='submit']").disabled = true;
		
		        return true;
		    }
		</script>
    </main>

    <jsp:include page="/common_footer.jsp" />
<script>

async function toggleLike(button) {

    // 로그인 확인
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