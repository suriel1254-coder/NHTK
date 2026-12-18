<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>自由掲示板投稿 | NHTK</title>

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
        HOME　/　コミュニティ　/　自由掲示板　/　投稿作成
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
            <h1>自由掲示板に投稿</h1>
            <p>日本での暮らしについて、自由にお話ししましょう。</p>
        </div>

    </section>

    <div class="write-guide">

        <svg class="icon" viewBox="0 0 24 24">
            <circle cx="12" cy="12" r="9"/>
            <path d="M12 11v6"/>
            <path d="M12 7h.01"/>
        </svg>

        <span>
            個人情報の掲載や、他の利用者を傷つける投稿はお控えください。
        </span>

    </div>

	 <form class="write-form"
	      id="freeForm"
	      action="${pageContext.request.contextPath}/community"
	      method="post">
	
	    <%-- 게시글 등록 요청 --%>
	    <input type="hidden"
	           name="t_gubun"
	           value="write">
	
	    <%-- 게시글 종류 --%>
	    <input type="hidden"
	           name="postType"
	           value="free">
	
	    <%-- 등록 요청 토큰 --%>
	    <input type="hidden"
	           name="communityToken"
	           value="${sessionScope.communityToken}">

        <div class="input-grid">

            <div class="form-group">

                <label for="category">カテゴリ</label>

                <select id="category" name="category" required>
                    <option value="">選択してください</option>
                    <option value="housing">住まい</option>
                    <option value="cost">生活費</option>
                    <option value="job">就職・転職</option>
                    <option value="study">留学</option>
                    <option value="working">ワーキングホリデー</option>
                    <option value="admin">行政手続き</option>
                    <option value="traffic">交通</option>
                    <option value="health">医療・健康</option>
                </select>

            </div>

            <div class="form-group">

                <label for="region">地域</label>

                <select id="region" name="region" required>
                    <option value="">地域を選択</option>
                    <option>北海道</option>
                    <option>東北</option>
                    <option>関東</option>
                    <option>中部</option>
                    <option>東海</option>
                    <option>近畿</option>
                    <option>中国</option>
                    <option>四国</option>
                    <option>九州</option>
                    <option>沖縄</option>
                </select>

            </div>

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
                      placeholder="質問や日々の出来事、みんなに共有したいことなどを自由に書いてください。"
                      required></textarea>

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
                       name="photos"
                       accept="image/jpeg,image/png,image/webp"
                       multiple
                       hidden>

                <span>最大5枚まで（JPG・PNG・WebP）</span>

            </div>

            <div id="preview" class="preview"></div>

        </div>

        <div class="button-area">

            <a class="cancel-button"
			   href="${pageContext.request.contextPath}/community/community_main.jsp">
			
			    キャンセル
			
			</a>

            <button class="submit-button" type="submit">

                <svg class="icon" viewBox="0 0 24 24">
                    <path d="M12 20h9"/>
                    <path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4Z"/>
                    <path d="M14 6l4 4"/>
                </svg>

                投稿する

            </button>

        </div>

    </form>

</main>

<jsp:include page="/common_footer.jsp" />

<script>

    // 메인에서 선택한 지역 가져오기
    const params = new URLSearchParams(window.location.search);
    const selectedRegion = params.get("region");

    if (selectedRegion) {

        const region = document.getElementById("region");

        if (Array.from(region.options).some(
            option => option.value === selectedRegion
        )) {
            region.value = selectedRegion;
        }
    }

    // 글자 수 표시
    const content = document.getElementById("content");

    content.addEventListener("input", function() {

        document.getElementById("count").textContent =
            this.value.length;
    });

    // 사진 첨부
    const photos = document.getElementById("photos");
    const preview = document.getElementById("preview");

    let imageFiles = [];

    photos.addEventListener("change", function() {

        const newFiles = Array.from(this.files);

        if (imageFiles.length + newFiles.length > 5) {
            alert("写真は5枚まで添付できます。");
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
    // 자유게시판 게시글 등록
    // ====================================

    document.getElementById("freeForm")
        .addEventListener("submit", function(event) {

            const category =
                document.getElementById("category").value;

            const region =
                document.getElementById("region").value;

            const title =
                document.getElementById("title").value.trim();

            const contentValue =
                document.getElementById("content").value.trim();


            // 카테고리 확인

            if (category === "") {

                event.preventDefault();

                alert("カテゴリを選択してください。");

                document.getElementById("category").focus();

                return;
            }


            // 지역 확인

            if (region === "") {

                event.preventDefault();

                alert("地域を選択してください。");

                document.getElementById("region").focus();

                return;
            }


            // 제목 확인

            if (title === "") {

                event.preventDefault();

                alert("タイトルを入力してください。");

                document.getElementById("title").focus();

                return;
            }


            // 본문 확인

            if (contentValue === "") {

                event.preventDefault();

                alert("本文を入力してください。");

                document.getElementById("content").focus();

                return;
            }


            // 게시글 등록 확인

            if (!confirm("この内容で投稿しますか？")) {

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