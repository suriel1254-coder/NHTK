<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>お知らせ作成 | NHTK</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/common_header.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/common_footer.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin_notice_write.css">

	<link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/community_font.css">
</head>

<body>

<jsp:include page="/common_header.jsp" />

<main class="notice-write-page">

    <!-- 현재 위치 -->
    <p class="breadcrumb">
        HOME　/　管理者　/　投稿管理　/　お知らせ作成
    </p>

    <!-- 페이지 제목 -->
    <section class="write-heading">

        <div class="heading-icon">
            <svg class="icon" viewBox="0 0 24 24">
                <path d="M3 9h5l12-5v16L8 15H3z"/>
                <path d="M8 9v6"/>
                <path d="M5 15l2 6h3l-2-6"/>
            </svg>
        </div>

        <div>
            <h1>お知らせを作成</h1>
            <p>コミュニティに掲載するお知らせを作成します。</p>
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
            お知らせは管理者のみ作成・編集できます。
        </span>

    </div>

    <!-- 공지 작성 -->
	   <form class="write-form"
	      id="noticeForm"
	      action="${pageContext.request.contextPath}/community"
	      method="post">
	
	    <input type="hidden"
	           name="t_gubun"
	           value="write">
	
	    <input type="hidden"
	           name="postType"
	           value="notice">
	
	    <input type="hidden"
	           name="communityToken"
	           value="${sessionScope.communityToken}">

        <div class="setting-row">

            <div class="form-group">

                <label for="visibility">
                    公開設定
                </label>

                <select id="visibility" name="visibility">
                    <option value="Y">公開</option>
                    <option value="N">非公開</option>
                </select>

            </div>

            <label class="check-label">

                <input type="checkbox"
                       name="pinned"
                       value="Y">

                一覧の上部に固定する

            </label>

        </div>

        <div class="form-group">

            <label for="title">
                タイトル <span class="required">必須</span>
            </label>

            <input type="text"
                   id="title"
                   name="title"
                   maxlength="100"
                   placeholder="タイトルを入力してください"
                   required>

        </div>

        <div class="form-group">

            <label for="content">
                本文 <span class="required">必須</span>
            </label>

            <textarea id="content"
                      name="content"
                      maxlength="5000"
                      placeholder="お知らせの内容を入力してください。"
                      required></textarea>

            <p class="text-count">
                <span id="count">0</span> / 5000
            </p>

        </div>

        <!-- 사진 첨부 -->
        <div class="form-group">

            <p class="field-title">画像添付</p>

            <div class="upload-box">

                <label for="photos" class="upload-button">

                    <svg class="icon" viewBox="0 0 24 24">
                        <rect x="3" y="3"
                              width="18" height="18" rx="3"/>
                        <circle cx="9" cy="9" r="2"/>
                        <path d="M4 18l5-5 3 3 4-5 5 6"/>
                    </svg>

                    画像を追加

                </label>

                <input type="file"
                       id="photos"
                       name="photos"
                       accept="image/jpeg,image/png,image/webp"
                       multiple
                       hidden>

                <span>最大5枚まで（JPG・PNG・WebP）</span>

            </div>

            <div id="preview" class="preview"></div>

        </div>

        <!-- 하단 버튼 -->
        <div class="button-area">

            <a class="cancel-button"
               href="${pageContext.request.contextPath}/community">
                キャンセル
            </a>

            <button class="submit-button" type="submit">

                <svg class="icon" viewBox="0 0 24 24">
                    <path d="M5 12l4 4L19 6"/>
                </svg>

                登録する

            </button>

        </div>

    </form>

</main>

<jsp:include page="/common_footer.jsp" />

<script>
    const content = document.getElementById("content");

    content.addEventListener("input", function() {
        document.getElementById("count").textContent =
            this.value.length;
    });

    const photos = document.getElementById("photos");
    const preview = document.getElementById("preview");

    let imageFiles = [];

    photos.addEventListener("change", function() {

        const newFiles = Array.from(this.files);

        if (imageFiles.length + newFiles.length > 5) {
            alert("画像は5枚まで添付できます。");
        } else if (newFiles.some(file =>
            !["image/jpeg", "image/png", "image/webp"].includes(file.type))) {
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
            button.setAttribute("aria-label", "画像を削除");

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

 			// 공지사항 등록 처리

		    document.getElementById("noticeForm")
		        .addEventListener("submit", function(event) {

            const title = document.getElementById("title");

            const content = document.getElementById("content");

            // 제목 확인
            if (title.value.trim() === "") {

                event.preventDefault();

                alert("タイトルを入力してください。");

                title.focus();

                return;
            }

            // 본문 확인
            if (content.value.trim() === "") {

                event.preventDefault();

                alert("本文を入力してください。");

                content.focus();

                return;
            }

            // 등록 확인
            if (!confirm("お知らせを登録しますか？")) {

                event.preventDefault();

                return;
            }

            // 중복 등록 방지
            this.querySelector(
                'button[type="submit"]'
            ).disabled = true;

        });
</script>

</body>
</html>