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

    <title>お知らせ編集 | NHTK</title>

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

    <%-- 관리자 권한 확인 --%>

    <c:choose>

        <c:when test="${t_isAdmin and t_dto.postType eq 'notice'}">

            <!-- 현재 위치 -->

            <p class="breadcrumb">

                HOME　/　管理者　/　投稿管理　/　お知らせ編集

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

                    <h1>お知らせを編集</h1>

                    <p>
                        コミュニティに掲載されたお知らせを編集します。
                    </p>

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


            <!-- 공지사항 수정 폼 -->

            <form class="write-form"
                  id="noticeForm"
                  action="${pageContext.request.contextPath}/community"
                  method="post">

                <%-- 수정 요청 --%>

                <input type="hidden"
                       name="t_gubun"
                       value="update">

                <%-- 게시글 종류 --%>

                <input type="hidden"
                       name="postType"
                       value="notice">

                <%-- 게시글 번호 --%>

                <input type="hidden"
                       name="no"
                       value="${t_dto.postNo}">

                <%-- 요청 토큰 --%>

                <input type="hidden"
                       name="communityToken"
                       value="${sessionScope.communityToken}">


                <!-- 공개 설정 및 상단 고정 -->

                <div class="setting-row">

                    <div class="form-group">

                        <label for="visibility">

                            公開設定

                        </label>

                        <select id="visibility"
                                name="visibility"
                                required>

                            <option value="Y"
                                ${t_dto.visibility eq 'Y'
                                    ? 'selected' : ''}>

                                公開

                            </option>

                            <option value="N"
                                ${t_dto.visibility eq 'N'
                                    ? 'selected' : ''}>

                                非公開

                            </option>

                        </select>

                    </div>


                    <!-- 기존 상단 고정 상태 유지 -->

                    <label class="check-label">

                        <input type="checkbox"
                               name="pinned"
                               value="Y"
                               ${t_dto.pinned eq 'Y'
                                   ? 'checked' : ''}>

                        一覧の上部に固定する

                    </label>

                </div>


                <!-- 기존 제목 불러오기 -->

                <div class="form-group">

                    <label for="title">

                        タイトル

                        <span class="required">
                            必須
                        </span>

                    </label>

                    <input type="text"
                           id="title"
                           name="title"
                           maxlength="100"
                           value="<c:out value='${t_dto.title}'/>"
                           placeholder="タイトルを入力してください"
                           required>

                </div>


                <!-- 기존 본문 불러오기 -->

                <div class="form-group">

                    <label for="content">

                        本文

                        <span class="required">
                            必須
                        </span>

                    </label>

                    <textarea id="content"
                              name="content"
                              maxlength="5000"
                              placeholder="お知らせの内容を入力してください。"
                              required><c:out value="${t_dto.content}"/></textarea>

                    <p class="text-count">

                        <span id="count">0</span> / 5000

                    </p>

                </div>


                <!-- 사진 첨부 미리보기 -->

                <div class="form-group">

                    <p class="field-title">
                        画像添付
                    </p>

                    <div class="upload-box">

                        <label for="photos"
                               class="upload-button">

                            <svg class="icon"
                                 viewBox="0 0 24 24">

                                <rect x="3" y="3"
                                      width="18"
                                      height="18"
                                      rx="3"/>

                                <circle cx="9"
                                        cy="9"
                                        r="2"/>

                                <path d="M4 18l5-5 3 3 4-5 5 6"/>

                            </svg>

                            画像を追加

                        </label>

                        <input type="file"
                               id="photos"
                               accept="image/jpeg,image/png,image/webp"
                               multiple
                               hidden>

                        <span>
                            最大5枚まで（プレビューのみ）
                        </span>

                    </div>

                    <div id="preview"
                         class="preview"></div>

                </div>


                <!-- 하단 버튼 -->

                <div class="button-area">

                    <!-- 수정 취소 -->

                    <a class="cancel-button"
                       href="${pageContext.request.contextPath}/community?t_gubun=view&amp;no=${t_dto.postNo}">

                        キャンセル

                    </a>


                    <!-- 수정 저장 -->

                    <button class="submit-button"
                            type="submit">

                        <svg class="icon"
                             viewBox="0 0 24 24">

                            <path d="M5 12l4 4L19 6"/>

                        </svg>

                        変更を保存

                    </button>

                </div>

            </form>

        </c:when>


        <%-- 관리자 권한이 없는 경우 --%>

        <c:otherwise>

            <p>このページにアクセスする権限がありません。</p>

            <a href="${pageContext.request.contextPath}/community">
                一覧に戻る
            </a>

        </c:otherwise>

    </c:choose>

</main>

<jsp:include page="/common_footer.jsp" />


<script>

(function () {

    const form = document.getElementById("noticeForm");

    if (!form) {
        return;
    }


    // ====================================
    // 기존 본문 글자 수 표시
    // ====================================

    const content = document.getElementById("content");

    const count = document.getElementById("count");

    count.textContent = content.value.length;

    content.addEventListener("input", function () {

        count.textContent = this.value.length;

    });


    // ====================================
    // 사진 미리보기
    // ====================================

    const photos = document.getElementById("photos");

    const preview = document.getElementById("preview");

    let imageFiles = [];

    photos.addEventListener("change", function () {

        const newFiles = Array.from(this.files);

        if (imageFiles.length + newFiles.length > 5) {

            alert("画像は5枚まで添付できます。");

        } else if (newFiles.some(file =>

            !["image/jpeg", "image/png", "image/webp"]
                .includes(file.type))) {

            alert("JPG・PNG・WebP形式の画像を選択してください。");

        } else {

            imageFiles.push(...newFiles);
        }

        this.value = "";

        showImages();
    });


    function showImages() {

        preview.querySelectorAll("img")
            .forEach(function (img) {

                URL.revokeObjectURL(img.src);
            });

        preview.innerHTML = "";

        imageFiles.forEach(function (file, index) {

            const box = document.createElement("div");

            box.className = "preview-item";

            const img = document.createElement("img");

            img.src = URL.createObjectURL(file);

            img.alt = file.name;

            const button = document.createElement("button");

            button.type = "button";

            button.textContent = "×";

            button.setAttribute(
                "aria-label", "画像を削除"
            );

            button.onclick = function () {

                imageFiles.splice(index, 1);

                showImages();
            };

            box.appendChild(img);

            box.appendChild(button);

            preview.appendChild(box);
        });
    }


    // ====================================
    // 수정 전 유효성 검사
    // ====================================

    form.addEventListener("submit", function (event) {

        const title = document.getElementById("title");

        if (title.value.trim() === "") {

            event.preventDefault();

            alert("タイトルを入力してください。");

            title.focus();

            return;
        }

        if (content.value.trim() === "") {

            event.preventDefault();

            alert("本文を入力してください。");

            content.focus();

            return;
        }

        if (!confirm("変更内容を保存しますか？")) {

            event.preventDefault();

            return;
        }

        form.querySelector(
            'button[type="submit"]'
        ).disabled = true;

    });

})();

</script>

</body>

</html>