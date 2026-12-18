<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>


<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>居住レビュー作成 | NHTK</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/common_header.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/common_footer.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/review_write.css">
	
	<script src="${pageContext.request.contextPath}/js/community.js" defer></script>
	<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/community_font.css">
</head>

<body>

<jsp:include page="/common_header.jsp" />

<main class="review-write-page">

    <p class="breadcrumb">
        HOME　/　コミュニティ　/　居住レビュー作成
    </p>

    <!-- 페이지 제목 -->
    <section class="write-heading">

        <div class="heading-icon">

            <svg class="icon" viewBox="0 0 24 24">
                <path d="M20 3H7a3 3 0 0 0-3 3v12"/>
                <path d="M4 18a3 3 0 0 1 3-3h13V3"/>
                <path d="M4 18a3 3 0 0 0 3 3h13v-6"/>
                <path d="M8 7h8M8 10h5"/>
            </svg>

        </div>

        <div>
            <h1>居住レビューを書く</h1>
            <p>あなたの経験が、誰かの新しい暮らしの参考になります。</p>
        </div>

    </section>

    <div class="write-guide">

        <svg class="icon" viewBox="0 0 24 24">
            <circle cx="12" cy="12" r="9"/>
            <path d="M12 11v6"/>
            <path d="M12 7h.01"/>
        </svg>

        <span>
            実際に暮らした地域の情報や感想を共有してください。
        </span>

    </div>

	<form class="write-form"
	      id="reviewForm"
	      action="${pageContext.request.contextPath}/community"
	      method="post">
	
	    <%-- 게시글 등록 요청 --%>
	    <input type="hidden"
	           name="t_gubun"
	           value="write">
	
	    <%-- 게시글 종류 --%>
	    <input type="hidden"
	           name="postType"
	           value="review">
	
	    <%-- 등록 요청 토큰 --%>
	    <input type="hidden"
	           name="communityToken"
	           value="${sessionScope.communityToken}">

         <!-- 기본 정보 -->

        <h2 class="section-title">基本情報</h2>

        <!-- 첫 번째 줄 -->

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

                <label for="region">居住地域</label>

                <select id="region" name="region" required>

                    <option value="">地域を選択</option>
                    <option value="北海道">北海道</option>
                    <option value="東北">東北</option>
                    <option value="関東">関東</option>
                    <option value="中部">中部</option>
                    <option value="東海">東海</option>
                    <option value="近畿">近畿</option>
                    <option value="中国">中国</option>
                    <option value="四国">四国</option>
                    <option value="九州">九州</option>
                    <option value="沖縄">沖縄</option>

                </select>

            </div>

        </div>


        <!-- 두 번째 줄 -->

        <div class="location-grid">

            <!-- 도도부현 -->

            <div class="form-group">

                <label for="prefecture">都道府県</label>

                <select id="prefecture"
                        name="prefecture"
                        required
                        disabled>

                    <option value="">都道府県を選択</option>

                </select>

            </div>


            <!-- 세부 지역 -->

            <div class="form-group">

                <label for="area">エリア</label>

                <select id="area"
                        name="area"
                        required
                        disabled>

                    <option value="">エリアを選択</option>

                </select>

                <!-- 기타 지역 직접 입력 -->

                <input type="text"
                       id="otherArea"
                       name="otherArea"
                       class="other-area"
                       maxlength="50"
                       placeholder="エリア名を入力してください"
                       aria-label="その他のエリア"
                       hidden
                       disabled>

            </div>


            <!-- 거주 목적 -->

            <div class="form-group">

                <label for="purpose">居住目的</label>

                <select id="purpose" name="purpose" required>

                    <option value="">選択してください</option>
                    <option value="job">就職</option>
                    <option value="study">留学</option>
                    <option value="working">ワーキングホリデー</option>
                    <option value="other">その他</option>

                </select>

            </div>

        </div>
        <!-- 거주 정보 -->
        <h2 class="section-title">暮らしの情報</h2>

        <div class="living-info">

            <div class="form-group">

                <label for="period">居住期間</label>

                <div class="unit-input">
                    <input type="number"
                           id="period"
                           name="period"
                           min="1"
                           placeholder="12"
                           required>
                    <span>か月</span>
                </div>

            </div>

            <div class="form-group">

                <label for="rent">月額家賃</label>

                <div class="unit-input">
                    <input type="number"
                           id="rent"
                           name="rent"
                           min="0"
                           placeholder="75000"
                           required>
                    <span>円</span>
                </div>

            </div>

            <div class="form-group">

                <label for="livingCost">月の生活費（家賃込み）</label>

                <div class="unit-input">
                    <input type="number"
                           id="livingCost"
                           name="livingCost"
                           min="0"
                           placeholder="160000"
                           required>
                    <span>円</span>
                </div>

            </div>

        </div>

        <!-- 별점 평가 -->
        <section class="rating-box">

            <h2>総合満足度</h2>

            <div class="star-rating">

                <input type="radio" id="star5"
                       name="rating" value="5" required>
                <label for="star5" aria-label="5点">★</label>

                <input type="radio" id="star4"
                       name="rating" value="4">
                <label for="star4" aria-label="4点">★</label>

                <input type="radio" id="star3"
                       name="rating" value="3">
                <label for="star3" aria-label="3点">★</label>

                <input type="radio" id="star2"
                       name="rating" value="2">
                <label for="star2" aria-label="2点">★</label>

                <input type="radio" id="star1"
                       name="rating" value="1">
                <label for="star1" aria-label="1点">★</label>

            </div>

            <span id="ratingValue">0 / 5</span>

        </section>

        <!-- 후기 작성 -->
        <h2 class="section-title">レビュー内容</h2>

        <div class="form-group">

            <label for="title">
                タイトル <span class="required">必須</span>
            </label>

            <input type="text"
                   id="title"
                   name="title"
                   maxlength="100"
                   placeholder="例：東京都での住まい探しの体験談"
                   required>

        </div>

        <div class="form-group">

            <label for="content">
                本文 <span class="required">必須</span>
            </label>

            <textarea id="content"
                      name="content"
                      maxlength="5000"
                      placeholder="実際に暮らして感じたことや、良かった点、不便だった点などを自由に書いてください。"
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
			   href="${pageContext.request.contextPath}/community">
			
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


    // 별점 표시
    document.querySelectorAll('input[name="rating"]')
        .forEach(function(star) {

            star.addEventListener("change", function() {

                document.getElementById("ratingValue").textContent =
                    this.value + " / 5";
            });
        });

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
    // 거주 후기 게시글 등록
    // ====================================

    document.getElementById("reviewForm")
        .addEventListener("submit", function(event) {

            const title =
                document.getElementById("title").value.trim();

            const contentValue =
                document.getElementById("content").value.trim();

            const rent =
                Number(document.getElementById("rent").value);

            const livingCost =
                Number(document.getElementById("livingCost").value);

            const rating =
                document.querySelector('input[name="rating"]:checked');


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


            // 월세 및 생활비 확인

            if (livingCost < rent) {

                event.preventDefault();

                alert("生活費には家賃を含めてください。");

                document.getElementById("livingCost").focus();

                return;
            }


            // 별점 확인

            if (!rating) {

                event.preventDefault();

                alert("満足度を選択してください。");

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