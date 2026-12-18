<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>コミュニティ | NHTK</title>

    <link rel="stylesheet"
          href="<c:url value='/css/common_header.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/common_footer.css' />">

    <link rel="stylesheet"
          href="<c:url value='/css/community_main.css' />">

	<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/community_font.css">

</head>

<body>

<jsp:include page="/common_header.jsp" />

<main class="community-page">

    <%-- ======================================
         SVG 아이콘
    ====================================== --%>

    <svg class="icon-definitions"
         width="0"
         height="0"
         aria-hidden="true"
         focusable="false">

        <defs>

            <%-- 확성기 --%>

            <symbol id="community-megaphone"
                    viewBox="0 0 24 24">

                <path d="M4 9h4l11-5v15L8 14H4a2 2 0 0 1-2-2v-1a2 2 0 0 1 2-2Z"/>

                <path d="M8 9v5m-3 0 2 6h3l-2-6m14-5v5"/>

            </symbol>


            <%-- 책 --%>

            <symbol id="community-book"
                    viewBox="0 0 24 24">

                <path d="M7 3h12v18H7a3 3 0 0 1-3-3V6a3 3 0 0 1 3-3Z"/>

                <path d="M4 18a3 3 0 0 1 3-3h12M8 7h7M8 10h4"/>

            </symbol>


            <%-- 말풍선 --%>

            <symbol id="community-chat"
                    viewBox="0 0 24 24">

                <path d="M21 11.5c0 4.7-4 8.5-9 8.5-1.6 0-3-.3-4.3-.9L3 21l1.5-4.4A8 8 0 0 1 3 11.5C3 6.8 7 3 12 3s9 3.8 9 8.5Z"/>

            </symbol>


            <%-- 연필 --%>

            <symbol id="community-pencil"
                    viewBox="0 0 24 24">

                <path d="m14.5 5.5 4 4M3 21l4.8-1 12-12a2.8 2.8 0 0 0-4-4l-12 12L3 21Z"/>

            </symbol>


            <%-- 검색 --%>

            <symbol id="community-search"
                    viewBox="0 0 24 24">

                <circle cx="10" cy="10" r="6.5"/>

                <path d="m15 15 5.5 5.5"/>

            </symbol>


            <%-- 안내 --%>

            <symbol id="community-info"
                    viewBox="0 0 24 24">

                <circle cx="12" cy="12" r="9"/>

                <path d="M12 11v6m0-10v.3"/>

            </symbol>


            <%-- 조회수 --%>

            <symbol id="community-eye"
                    viewBox="0 0 24 24">

                <path d="M2 12s3.5-7 10-7
                         10 7 10 7
                         -3.5 7-10 7
                         -10-7-10-7Z"/>

                <circle cx="12" cy="12" r="3"/>

            </symbol>

        </defs>

    </svg>


    <%-- ======================================
         현재 위치
    ====================================== --%>

    <p class="breadcrumb">

        HOME <span>/</span> コミュニティ

    </p>


    <%-- ======================================
         페이지 소개
    ====================================== --%>

    <section class="page-intro"
             aria-labelledby="community-title">

        <h1 id="community-title">

            日本の暮らしを、みんなで共有

        </h1>

        <p>

            日本での居住・生活の経験や地域の情報を、<br>
            利用者同士で自由に共有できるコミュニティです。

        </p>

    </section>


    <%-- ======================================
         게시판 종류
    ====================================== --%>

    <nav class="board-tabs" aria-label="投稿の種類">

        <button class="board-tab notice-tab"
                type="button">

            <svg class="icon" aria-hidden="true">
                <use href="#community-megaphone"/>
            </svg>

            お知らせ

        </button>


        <button class="board-tab review-tab"
                type="button">

            <svg class="icon" aria-hidden="true">
                <use href="#community-book"/>
            </svg>

            居住レビュー

        </button>


        <button class="board-tab free-tab"
                type="button">

            <svg class="icon" aria-hidden="true">
                <use href="#community-chat"/>
            </svg>

            自由掲示板

        </button>

    </nav>


    <%-- ======================================
         커뮤니티 이용 안내
    ====================================== --%>

    <aside class="guide-note">

        <svg class="icon info-icon"
             aria-hidden="true">

            <use href="#community-info"/>

        </svg>

        <div>

            <strong>コミュニティのご利用案内</strong>

            <p>
                日本での生活に関する情報交換・質問・体験の共有ができます。
                投稿の前に、コミュニティ利用規約をご確認ください。
            </p>

        </div>

    </aside>


    <%-- ======================================
         게시글 검색
    ====================================== --%>

		<form class="filter-form"
		      action="${pageContext.request.contextPath}/community"
		      method="get">
		
		    <input type="hidden"
		           name="t_gubun"
		           value="list">
		
		    <%-- 카테고리 --%>
		
		    <label class="field">
		
		        <span>カテゴリ</span>
		
		        <select name="category">
		
		            <option value="">すべて</option>
		
		            <option value="housing"
		                ${t_category eq 'housing' ? 'selected' : ''}>
		                住まい
		            </option>
		
		            <option value="cost"
		                ${t_category eq 'cost' ? 'selected' : ''}>
		                生活費
		            </option>
		
		            <option value="job"
		                ${t_category eq 'job' ? 'selected' : ''}>
		                就職・転職
		            </option>
		
		            <option value="study"
		                ${t_category eq 'study' ? 'selected' : ''}>
		                留学
		            </option>
		
		            <option value="working"
		                ${t_category eq 'working' ? 'selected' : ''}>
		                ワーキングホリデー
		            </option>
		
		            <option value="admin"
		                ${t_category eq 'admin' ? 'selected' : ''}>
		                行政手続き
		            </option>
		
		            <option value="traffic"
		                ${t_category eq 'traffic' ? 'selected' : ''}>
		                交通
		            </option>
		
		            <option value="health"
		                ${t_category eq 'health' ? 'selected' : ''}>
		                医療・健康
		            </option>
		
		        </select>
		
		    </label>
		
		    <%-- 지역 --%>
		
		    <label class="field">
		
		        <span>地域</span>
		
		        <select name="region">
		
		            <option value="">すべての地域</option>
		
		            <c:forTokens var="area"
		                         delims=","
		                         items="北海道,東北,関東,中部,東海,近畿,中国,四国,九州,沖縄">
		
		                <option value="${area}"
		                    ${t_region eq area ? 'selected' : ''}>
		
		                    ${area}
		
		                </option>
		
		            </c:forTokens>
		
		        </select>
		
		    </label>
		
		    <%-- 키워드 --%>
		
		    <label class="field">
		
		        <span>キーワード</span>
		
		        <span class="search-input">
		
		            <svg class="icon" aria-hidden="true">
		                <use href="#community-search"/>
		            </svg>
		
		            <input type="search"
		                   name="keyword"
		                   value="<c:out value='${t_keyword}'/>"
		                   placeholder="キーワードを入力">
		
		        </span>
		
		    </label>
		
		    <%-- 검색 버튼 --%>
		
		    <button class="search-button"
		            type="submit">
		
		        検索
		
		    </button>
		
		</form>
        <%-- 검색 버튼 --%>

        <button class="search-button"
                type="submit">

            検索

        </button>

    </form>


    <%-- ======================================
         DB 게시글 목록
    ====================================== --%>

    <section class="post-list"
             aria-label="投稿一覧">

        <c:choose>

            <%-- DB 조회 오류 --%>

            <c:when test="${not empty t_error}">

                <p style="text-align:center;
                          padding:40px 0;
                          color:#b45265;">

                    <c:out value="${t_error}" />

                </p>

            </c:when>


            <%-- 등록된 게시글이 없을 경우 --%>

            <c:when test="${empty t_dtos}">

                <p style="text-align:center;
                          padding:40px 0;
                          color:#718091;">

                    登録された投稿がありません。

                </p>

            </c:when>


            <%-- 등록된 게시글이 있을 경우 --%>

            <c:otherwise>

                <c:forEach items="${t_dtos}" var="dto">


				<%-- 게시글 한 줄 --%>
				
				<a class="post-row"
					data-post-type="${dto.postType}"
				    href="${pageContext.request.contextPath}/community?t_gubun=view&amp;no=${dto.postNo}">
                
                        <%-- 게시판 종류 및 지역 태그 --%>

                        <div class="post-tags">

                            <c:choose>


                                <%-- 공지사항 --%>

                                <c:when test="${dto.postType eq 'notice'}">

                                    <span class="tag notice-tag">
                                        お知らせ
                                    </span>

                                    <c:if test="${dto.pinned eq 'Y'}">

                                        <span class="tag important-tag">
                                            重要
                                        </span>

                                    </c:if>

                                </c:when>


                                <%-- 거주 후기 --%>

                                <c:when test="${dto.postType eq 'review'}">

                                    <span class="tag review-tag">
                                        居住レビュー
                                    </span>

                                    <span class="tag region-tag">

                                        <c:out value="${dto.region}" />

                                    </span>

                                </c:when>


                                <%-- 자유게시판 --%>

                                <c:when test="${dto.postType eq 'free'}">

                                    <span class="tag free-tag">
                                        自由掲示板
                                    </span>

                                    <span class="tag kansai-tag">

                                        <c:out value="${dto.region}" />

                                    </span>

                                </c:when>


                            </c:choose>

                        </div>


                        <%-- 게시글 제목 및 작성자 --%>

                        <div class="post-text">

                            <h2>

                                <c:out value="${dto.title}" />

                            </h2>

                            <p>

                                <c:choose>

                                    <c:when test="${dto.postType eq 'notice'}">

                                        管理者

                                    </c:when>

                                    <c:otherwise>

                                        <c:out value="${dto.memberId}" />

                                    </c:otherwise>

                                </c:choose>

                               　・　

                                <c:out value="${dto.regDate}" />

                            </p>

                        </div>


                        <%-- 조회수 및 댓글 수 --%>

						<div class="post-stats">
						
						    <%-- 조회수 --%>
						    <span class="comment-count">
						
						        <svg class="icon" aria-hidden="true">
						            <use href="#community-eye"/>
						        </svg>
						
						        閲覧
						
						        <c:out value="${dto.hit}" default="0"/>
						
						    </span>
						
						
						    <%-- 공지사항 제외 --%>
						    <c:if test="${dto.postType ne 'notice'}">
						
						        <%-- 댓글 개수 --%>
						        <span class="comment-count">
						
						            <svg class="icon" aria-hidden="true">
						                <use href="#community-chat"/>
						            </svg>
						
						            コメント
						
						            <c:out value="${dto.commentCount}" default="0"/>
						
						        </span>
						
						
						        <%-- 좋아요 개수 --%>
						        <span class="comment-count">
						
						            <svg class="icon"
						                 viewBox="0 0 24 24"
						                 fill="none"
						                 stroke="currentColor"
						                 stroke-width="1.7"
						                 stroke-linecap="round"
						                 stroke-linejoin="round"
						                 aria-hidden="true">
						
						                <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0
						                         L12 5.67l-1.06-1.06
						                         a5.5 5.5 0 0 0-7.78 7.78
						                         L12 21.23l8.84-8.84
						                         a5.5 5.5 0 0 0 0-7.78Z"/>
						
						            </svg>
						
						            いいね
						
						            <c:out value="${dto.likeCount}" default="0"/>
						
						        </span>
						
						    </c:if>
						
						</div>
                    </a>

                </c:forEach>

            </c:otherwise>

        </c:choose>

    </section>


    <%-- ======================================
         글쓰기 영역
    ====================================== --%>
	<c:if test="${not empty sessionScope.sessionId}">
    
    <form class="compose"
          id="post-form"
          method="get">

        <h2>

            <svg class="icon"
                 aria-hidden="true">

                <use href="#community-pencil"/>

            </svg>

            投稿する

        </h2>


        <div class="compose-bottom">

            <div class="compose-options">

                <label>

                    <input type="radio"
                           name="postType"
                           value="review"
                           checked>

                    居住レビュー

                </label>


                <label>

                    <input type="radio"
                           name="postType"
                           value="free">

                    自由掲示板

                </label>

				<%-- 관리자 전용 공지사항 작성 --%>

				<c:if test="${t_isAdmin}">
				
				    <label>
				
				        <input type="radio"
				               name="postType"
				               value="notice">
				
				        お知らせ
				
				    </label>
				
				</c:if>

            </div>


            <button class="post-button"
                    type="submit">

                投稿する

            </button>

        </div>

    </form>
</c:if>
</main>


<%-- 공통 푸터 --%>

<jsp:include page="/common_footer.jsp" />


<%-- ======================================
     글쓰기 페이지 이동
====================================== --%>

<script>

			document.getElementById("post-form")
			?.addEventListener("submit", function(event) {

            event.preventDefault();

            const postType =
                this.querySelector('input[name="postType"]:checked');

            if (!postType) {

                alert("投稿の種類を選択してください。");

                return;
            }


            // 거주 후기 작성 페이지
            if (postType.value === "review") {

                location.href =
                    "${pageContext.request.contextPath}/community?t_gubun=writeForm&postType=review";

            }

            // 자유게시판 작성 페이지
            else if (postType.value === "free") {

                location.href =
                    "${pageContext.request.contextPath}/community?t_gubun=writeForm&postType=free";

            }
         // 관리자 공지사항 작성 페이지

            else if (postType.value === "notice") {

                location.href =
                    "${pageContext.request.contextPath}/community?t_gubun=writeForm&postType=notice";
            }

        });

</script>
<script>

(function () {

    const tabs = document.querySelectorAll(".board-tab");

    const posts = document.querySelectorAll(
        ".post-row[data-post-type]"
    );

    const postList = document.querySelector(".post-list");

    if (!postList || tabs.length === 0) {
        return;
    }

    const tabTypes = {
        "notice-tab": "notice",
        "review-tab": "review",
        "free-tab": "free"
    };

    let selectedType = "";

    // 게시글이 없을 때 안내 문구
    const emptyMessage = document.createElement("p");

    emptyMessage.textContent = "登録された投稿がありません。";

    emptyMessage.style.textAlign = "center";
    emptyMessage.style.padding = "40px 0";
    emptyMessage.style.color = "#888";
    emptyMessage.style.display = "none";

    postList.appendChild(emptyMessage);


    // 게시글 종류 확인
    function getTabType(tab) {

        return Object.keys(tabTypes)
            .filter(key => tab.classList.contains(key))
            .map(key => tabTypes[key])[0] || "";
    }


    // 게시글 분류
    function filterPosts(type) {

        selectedType = type;

        let visibleCount = 0;

        posts.forEach(function (post) {

            const postType = post.dataset.postType;

            if (type === "" || postType === type) {

                post.style.removeProperty("display");

                visibleCount++;

            } else {

                post.style.setProperty(
                    "display", "none", "important"
                );
            }
        });


        // 선택된 버튼 표시
        tabs.forEach(function (tab) {

            const active =
                getTabType(tab) === selectedType
                && selectedType !== "";

            tab.classList.toggle("selected-tab", active);

            tab.setAttribute("aria-pressed", active);
        });


        // 게시글 없음 안내
        emptyMessage.style.display =
            posts.length > 0 && visibleCount === 0
            ? "block" : "none";


        // 현재 선택 상태를 주소에 저장
        const url = new URL(window.location.href);

        if (type) {

            url.searchParams.set("boardType", type);

        } else {

            url.searchParams.delete("boardType");
        }

        history.replaceState(null, "", url);


        // 검색 시 게시판 선택 유지
        const searchForm = document.querySelector(
            'input[name="keyword"]'
        )?.form;

        if (searchForm) {

            let hidden = searchForm.querySelector(
                'input[name="boardType"]'
            );

            if (!hidden) {

                hidden = document.createElement("input");

                hidden.type = "hidden";
                hidden.name = "boardType";

                searchForm.appendChild(hidden);
            }

            hidden.value = type;
            hidden.disabled = !type;
        }
    }


    // 버튼 클릭 이벤트
    tabs.forEach(function (tab) {

        tab.addEventListener("click", function () {

            const type = getTabType(this);

            // 같은 버튼을 다시 누르면 전체보기
            if (selectedType === type) {

                filterPosts("");

            } else {

                filterPosts(type);
            }
        });
    });


    // 새로고침 시 선택 상태 유지
    const params = new URLSearchParams(
        window.location.search
    );

    const savedType = params.get("boardType");

    if (["notice", "review", "free"].includes(savedType)) {

        filterPosts(savedType);

    } else {

        filterPosts("");
    }

})();

</script>
</body>
</html>