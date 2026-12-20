<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%-- 작성자 이외의 직접 접근 차단 --%>
<c:if test="${empty requestScope.t_dto
              or not requestScope.t_isWriter
              or requestScope.t_dto.postType ne 'review'}">
    <c:redirect url="/community"/>
</c:if>

<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>居住レビュー編集 | NHTK</title>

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
        HOME　/　コミュニティ　/　居住レビュー編集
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

            <h1>居住レビューを編集する</h1>

            <p>投稿したレビューの内容を変更できます。</p>

        </div>

    </section>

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

    <form class="write-form"
          id="reviewForm"
          action="${pageContext.request.contextPath}/community"
          method="post">

        <%-- 수정 요청 구분 --%>
        <input type="hidden" name="t_gubun" value="update">
        <input type="hidden"
		       name="communityToken"
		       value="${sessionScope.communityToken}">

        <%-- 수정할 게시글 번호 --%>
        <input type="hidden" name="no" value="${t_dto.postNo}">

        <!-- 기본 정보 -->

        <h2 class="section-title">基本情報</h2>

        <div class="input-grid">

            <!-- 카테고리 -->

            <div class="form-group">

                <label for="category">カテゴリ</label>

                <select id="category" name="category" required>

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

            <!-- 거주 지역 -->

            <div class="form-group">

                <label for="region">居住地域</label>

                <select id="region" name="region" required
                        data-saved="<c:out value='${t_dto.region}'/>">

                    <option value="">地域を選択</option>

                    <c:forTokens var="regionName"
                                 delims=","
                                 items="北海道,東北,関東,中部,東海,近畿,中国,四国,九州,沖縄">

                        <option value="${regionName}"
                            ${t_dto.region eq regionName ? 'selected' : ''}>

                            ${regionName}

                        </option>

                    </c:forTokens>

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
                        data-saved="<c:out value='${t_dto.prefecture}'/>"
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
                        data-saved="<c:out value='${t_dto.area}'/>"
                        required
                        disabled>

                    <option value="">エリアを選択</option>

                </select>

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

                    <option value="job"
                        ${t_dto.purpose eq 'job' ? 'selected' : ''}>
                        就職
                    </option>

                    <option value="study"
                        ${t_dto.purpose eq 'study' ? 'selected' : ''}>
                        留学
                    </option>

                    <option value="working"
                        ${t_dto.purpose eq 'working' ? 'selected' : ''}>
                        ワーキングホリデー
                    </option>

                    <option value="other"
                        ${t_dto.purpose eq 'other' ? 'selected' : ''}>
                        その他
                    </option>

                </select>

            </div>

        </div>

        <!-- 거주 정보 -->

        <h2 class="section-title">暮らしの情報</h2>

        <div class="living-info">

            <!-- 거주 기간 -->

            <div class="form-group">

                <label for="period">居住期間</label>

                <div class="unit-input">

                    <input type="number"
                           id="period"
                           name="period"
                           min="1"
                           max="99999"
                           value="${t_dto.period gt 0 ? t_dto.period : ''}"
                           placeholder="12"
                           required>

                    <span>か月</span>

                </div>

            </div>

            <!-- 월세 -->

            <div class="form-group">

                <label for="rent">月額家賃</label>

                <div class="unit-input">

                    <input type="number"
                           id="rent"
                           name="rent"
                           min="0"
                           value="${t_dto.period gt 0 ? t_dto.rent : ''}"
                           placeholder="75000"
                           required>

                    <span>円</span>

                </div>

            </div>

            <!-- 생활비 -->

            <div class="form-group">

                <label for="livingCost">
                    月の生活費（家賃込み）
                </label>

                <div class="unit-input">

                    <input type="number"
                           id="livingCost"
                           name="livingCost"
                           min="0"
                           value="${t_dto.period gt 0 ? t_dto.livingCost : ''}"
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

                <input type="radio"
                       id="star5"
                       name="rating"
                       value="5"
                       ${t_dto.rating eq 5 ? 'checked' : ''}
                       required>

                <label for="star5" aria-label="5点">★</label>

                <input type="radio"
                       id="star4"
                       name="rating"
                       value="4"
                       ${t_dto.rating eq 4 ? 'checked' : ''}>

                <label for="star4" aria-label="4点">★</label>

                <input type="radio"
                       id="star3"
                       name="rating"
                       value="3"
                       ${t_dto.rating eq 3 ? 'checked' : ''}>

                <label for="star3" aria-label="3点">★</label>

                <input type="radio"
                       id="star2"
                       name="rating"
                       value="2"
                       ${t_dto.rating eq 2 ? 'checked' : ''}>

                <label for="star2" aria-label="2点">★</label>

                <input type="radio"
                       id="star1"
                       name="rating"
                       value="1"
                       ${t_dto.rating eq 1 ? 'checked' : ''}>

                <label for="star1" aria-label="1点">★</label>

            </div>

            <span id="ratingValue">${t_dto.rating} / 5</span>

        </section>

        <!-- 후기 내용 -->

        <h2 class="section-title">レビュー内容</h2>

        <div class="form-group">

            <label for="title">
                タイトル <span class="required">必須</span>
            </label>

            <input type="text"
                   id="title"
                   name="title"
                   maxlength="100"
                   value="<c:out value='${t_dto.title}'/>"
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
                      placeholder="レビュー内容を入力してください"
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
                       name="photos"
                       accept="image/jpeg,image/png,image/webp"
                       multiple
                       hidden>

                <span>最大5枚まで（JPG・PNG・WebP）</span>

            </div>

            <div id="preview" class="preview"></div>

        </div>

        <!-- 취소 및 수정 버튼 -->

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

window.addEventListener("load", function() {

    // ====================================
    // DB에 저장된 지역 정보 불러오기
    // ====================================

    const region = document.getElementById("region");
    const prefecture = document.getElementById("prefecture");
    const area = document.getElementById("area");
    const otherArea = document.getElementById("otherArea");

    const savedRegion = region.dataset.saved;
    const savedPrefecture = prefecture.dataset.saved;
    const savedArea = area.dataset.saved;

    if (savedRegion) {

        region.value = savedRegion;

        region.dispatchEvent(
            new Event("change", { bubbles: true })
        );

    }

    if (savedPrefecture && !prefecture.disabled) {

        prefecture.value = savedPrefecture;

        if (prefecture.value) {

            prefecture.dispatchEvent(
                new Event("change", { bubbles: true })
            );

        }
    }

    if (savedArea && !area.disabled) {

        const exists = Array.from(area.options).some(
            option => option.value === savedArea
        );

        if (exists) {

            area.value = savedArea;

        } else {

            // 직접 입력했던 세부 지역 복원

            const otherOption = Array.from(area.options).find(
                option => option.value === "other"
                    || option.textContent.trim() === "その他"
            );

            if (otherOption) {

                area.value = otherOption.value;

            } else {

                area.add(new Option(savedArea, savedArea));

                area.value = savedArea;
            }
        }

        area.dispatchEvent(
            new Event("change", { bubbles: true })
        );

        if (!exists && !otherArea.disabled) {

            otherArea.value = savedArea;
        }
    }

});


// ====================================
// 별점 표시
// ====================================

document.querySelectorAll('input[name="rating"]')
    .forEach(function(star) {

        star.addEventListener("change", function() {

            document.getElementById("ratingValue").textContent =
                this.value + " / 5";

        });

    });


// ====================================
// 본문 글자 수 표시
// ====================================

const content = document.getElementById("content");

document.getElementById("count").textContent =
    content.value.length;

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


//====================================
//수정 내용 저장
//====================================

document.getElementById("reviewForm")
 .addEventListener("submit", function(event) {

     const rent =
         Number(document.getElementById("rent").value);

     const livingCost =
         Number(document.getElementById("livingCost").value);

     // 생활비 확인
     if (livingCost < rent) {

         event.preventDefault();

         alert("生活費には家賃を含めてください。");

         return;
     }

     // 수정 확인
     if (!confirm("変更内容を保存しますか？")) {

         event.preventDefault();

         return;
     }

 });

</script>

</body>
</html>