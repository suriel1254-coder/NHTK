<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%-- 작성자 이외의 직접 접근 차단 --%>
<c:if test="${empty requestScope.t_dto
              or not requestScope.t_isWriter
              or requestScope.t_dto.postType ne 'free'}">

    <c:redirect url="/community"/>

</c:if>

<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>自由掲示板編集 | NHTK</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/common_header.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/common_footer.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/free_write.css">
	<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/community_font.css">
</head>

<body>

<jsp:include page="/common_header.jsp" />

<main class="free-write-page">

    <p class="breadcrumb">
        HOME　/　コミュニティ　/　自由掲示板　/　投稿編集
    </p>

    <!-- 페이지 제목 -->

    <section class="write-heading">

        <div class="heading-icon">

            <svg class="icon" viewBox="0 0 24 24">

                <path d="M21 11.5a8.5 8.5 0 0 1-8.5 8.5
                         9 9 0 0 1-4-.9L3 21l1.9-5.5
                         A8.5 8.5 0 1 1 21 11.5Z"/>

            </svg>

        </div>

        <div>

            <h1>自由掲示板の投稿を編集する</h1>

            <p>投稿した内容を変更できます。</p>

        </div>

    </section>

    <!-- 안내 문구 -->

    <div class="write-guide">

        <svg class="icon" viewBox="0 0 24 24">

            <circle cx="12" cy="12" r="9"/>

            <path d="M12 11v6"/>

            <path d="M12 7h.01"/>

        </svg>

        <span>
            変更内容を確認してから保存してください。
        </span>

    </div>

    <!-- 게시글 수정 폼 -->

    <form class="write-form"
          id="freeForm"
          action="${pageContext.request.contextPath}/community"
          method="post">

        <%-- 수정 요청 --%>
        <input type="hidden"
               name="t_gubun"
               value="update">

        <%-- 수정 요청 토큰 --%>
        <input type="hidden"
               name="communityToken"
               value="${sessionScope.communityToken}">

        <%-- 수정할 게시글 번호 --%>
        <input type="hidden"
               name="no"
               value="${t_dto.postNo}">

        <div class="input-grid">

            <!-- 카테고리 -->

            <div class="form-group">

                <label for="category">カテゴリ</label>

                <select id="category"
                        name="category"
                        required>

                    <option value="">選択してください</option>

                    <option value="housing"
                        ${t_dto.category eq 'housing' ? 'selected' : ''}>
                        住まい
                    </option>

                    <option value="cost"
                        ${t_dto.category eq 'cost' ? 'selected' : ''}>
                        生活費
                    </option>

                    <option value="job"
                        ${t_dto.category eq 'job' ? 'selected' : ''}>
                        就職・転職
                    </option>

                    <option value="study"
                        ${t_dto.category eq 'study' ? 'selected' : ''}>
                        留学
                    </option>

                    <option value="working"
                        ${t_dto.category eq 'working' ? 'selected' : ''}>
                        ワーキングホリデー
                    </option>

                    <option value="admin"
                        ${t_dto.category eq 'admin' ? 'selected' : ''}>
                        行政手続き
                    </option>

                    <option value="traffic"
                        ${t_dto.category eq 'traffic' ? 'selected' : ''}>
                        交通
                    </option>

                    <option value="health"
                        ${t_dto.category eq 'health' ? 'selected' : ''}>
                        医療・健康
                    </option>

                </select>

            </div>

            <!-- 지역 -->

            <div class="form-group">

                <label for="region">地域</label>

                <select id="region"
                        name="region"
                        required>

                    <option value="">地域を選択</option>

                    <c:forTokens var="area"
                                 delims=","
                                 items="北海道,東北,関東,中部,東海,近畿,中国,四国,九州,沖縄">

                        <option value="${area}"
                            ${t_dto.region eq area ? 'selected' : ''}>

                            ${area}

                        </option>

                    </c:forTokens>

                </select>

            </div>

        </div>

        <!-- 제목 -->

        <div class="form-group">

            <label for="title">

                タイトル
                <span class="required">必須</span>

            </label>

            <input type="text"
                   id="title"
                   name="title"
                   maxlength="100"
                   value="<c:out value='${t_dto.title}'/>"
                   placeholder="タイトルを入力してください"
                   required>

        </div>

        <!-- 본문 -->

        <div class="form-group">

            <label for="content">

                本文
                <span class="required">必須</span>

            </label>

            <textarea id="content"
                      name="content"
                      maxlength="5000"
                      placeholder="質問や日々の出来事、みんなに共有したいことなどを自由に書いてください。"
                      required><c:out value="${t_dto.content}"/></textarea>

            <p class="text-count">

                <span id="count">0</span> / 5000

            </p>

        </div>

        <!-- 사진 첨부 -->

        <div class="form-group">

            <p class="field-title">写真添付</p>

            <div class="upload-box">

                <label for="photos" class="upload-button">

                    <svg class="icon" viewBox="0 0 24 24">

                        <rect x="3" y="3"
                              width="18" height="18" rx="3"/>

                        <circle cx="9" cy="9" r="2"/>

                        <path d="M4 18l5-5 3 3 4-5 5 6"/>

                    </svg>

                    写真を追加

                </label>

                <input type="file"
                       id="photos"
                       accept="image/jpeg,image/png,image/webp"
                       multiple
                       hidden>

                <span>最大5枚まで（JPG・PNG・WebP）</span>

            </div>

            <div id="preview" class="preview"></div>

        </div>

        <!-- 취소 및 수정 저장 버튼 -->

        <div class="button-area">

            <a class="cancel-button"
               href="${pageContext.request.contextPath}/community?t_gubun=view&amp;no=${t_dto.postNo}">

                キャンセル

            </a>

            <button class="submit-button" type="submit">

                <svg class="icon" viewBox="0 0 24 24">

                    <path d="M12 20h9"/>

                    <path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4Z"/>

                    <path d="M14 6l4 4"/>

                </svg>

                変更を保存

            </button>

        </div>

    </form>

</main>

<jsp:include page="/common_footer.jsp" />

<script>

    // ====================================
    // 기존 본문 글자 수 표시
    // ====================================

    const content = document.getElementById("content");

    document.getElementById("count").textContent =
        content.value.length;


    // 본문 수정 시 글자 수 변경

    content.addEventListener("input", function() {

        document.getElementById("count").textContent =
            this.value.length;

    });


    // ====================================
    // 사진 첨부 및 미리보기
    // ====================================

    const photos = document.getElementById("photos");

    const preview = document.getElementById("preview");

    let imageFiles = [];

    photos.addEventListener("change", function() {

        const newFiles = Array.from(this.files);

        if (imageFiles.length + newFiles.length > 5) {

            alert("写真は5枚まで添付できます。");

        } else if (newFiles.some(file =>

            !["image/jpeg", "image/png", "image/webp"]
                .includes(file.type))) {

            alert("JPG・PNG・WebP形式の画像を選択してください。");

        } else {

            imageFiles.push(...newFiles);

        }

        showImages();

    });


    function showImages() {

        preview.querySelectorAll("img").forEach(function(img) {

            URL.revokeObjectURL(img.src);

        });

        preview.innerHTML = "";

        const data = new DataTransfer();

        imageFiles.forEach(function(file, index) {

            data.items.add(file);

            const box = document.createElement("div");

            box.className = "preview-item";

            const img = document.createElement("img");

            img.src = URL.createObjectURL(file);

            img.alt = file.name;

            const button = document.createElement("button");

            button.type = "button";

            button.textContent = "×";

            button.setAttribute("aria-label", "写真を削除");

            button.onclick = function() {

                imageFiles.splice(index, 1);

                showImages();

            };

            box.appendChild(img);

            box.appendChild(button);

            preview.appendChild(box);

        });

        photos.files = data.files;

    }


    // ====================================
    // 수정 내용 저장
    // ====================================

    document.getElementById("freeForm")
        .addEventListener("submit", function(event) {

            const title =
                document.getElementById("title").value.trim();

            const contentValue =
                document.getElementById("content").value.trim();

            // 제목 입력 확인

            if (title === "") {

                event.preventDefault();

                alert("タイトルを入力してください。");

                document.getElementById("title").focus();

                return;
            }

            // 본문 입력 확인

            if (contentValue === "") {

                event.preventDefault();

                alert("本文を入力してください。");

                document.getElementById("content").focus();

                return;
            }

            // 수정 확인창

            if (!confirm("変更内容を保存しますか？")) {

                event.preventDefault();

                return;
            }

        });

</script>

</body>
</html>