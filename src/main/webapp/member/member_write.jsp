<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NHTK - 新規会員登録</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common_header.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common_footer.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/member_write.css">
</head>
<body>
<jsp:include page="/common_header.jsp"/>

<main class="member-write-page">
    <div class="member-write-background"></div>

    <section class="member-write-container">
        <div class="member-write-card">
            <div class="member-brand">NHTK</div>
            <h1>新規会員登録</h1>
            <p class="member-description">日本での新しい生活を始めましょう。</p>

            <c:if test="${not empty sessionScope.memberMessage}">
                <div class="member-message">${sessionScope.memberMessage}</div>
                <c:remove var="memberMessage" scope="session"/>
            </c:if>

            <form class="member-write-form"
                  name="memberForm"
                  action="${pageContext.request.contextPath}/Member"
                  method="post"
                  onsubmit="return checkForm();">

                <input type="hidden" name="t_gubun" value="save">

                <div class="form-group">
                    <label for="t_id">ID</label>
                    <div class="id-input-row">
                        <input type="text" id="t_id" name="t_id"
                               placeholder="IDを入力してください" minlength="5" required>
                        <button type="button" class="id-check-button" onclick="checkId()">重複確認</button>
                    </div>
                    <p id="idMessage" class="input-message"></p>
                </div>

                <div class="form-group">
                    <label for="t_password">パスワード</label>
                    <input type="password" id="t_password" name="t_password"
                           placeholder="パスワードを入力してください" required>
                    <p id="passwordRule" class="input-message">8文字以上、記号を1つ以上含めてください。</p>
                </div>

                <div class="form-group">
                    <label for="t_password_check">パスワード確認</label>
                    <input type="password" id="t_password_check" name="t_password_check"
                           placeholder="パスワードをもう一度入力してください" required>
                    <p id="passwordMessage" class="input-message"></p>
                </div>

                <div class="form-group">
                    <label for="t_name">名前</label>
                    <input type="text" id="t_name" name="t_name"
                           placeholder="名前を入力してください" required>
                </div>

                <div class="form-group">
                    <label for="t_email">メールアドレス</label>
                    <input type="email" id="t_email" name="t_email"
                           placeholder="メールアドレスを入力してください" required>
                </div>

                <div class="form-group">
                    <label for="t_phone_country_code">電話番号</label>

                    <div class="phone-input-row">
                        <select id="t_phone_country_code" name="t_phone_country_code" required>
                            <option value="+81" selected>日本 (+81)</option>
                            <option value="+82">韓国 (+82)</option>
                            <option value="+1">アメリカ・カナダ (+1)</option>
                            <option value="+86">中国 (+86)</option>
                            <option value="+886">台湾 (+886)</option>
                            <option value="+44">イギリス (+44)</option>
                            <option value="+33">フランス (+33)</option>
                            <option value="+49">ドイツ (+49)</option>
                            <option value="+84">ベトナム (+84)</option>
                            <option value="+66">タイ (+66)</option>
                            <option value="+61">オーストラリア (+61)</option>
                            <option value="+65">シンガポール (+65)</option>
                            <option value="+63">フィリピン (+63)</option>
                            <option value="+91">インド (+91)</option>
                            <option value="+7">ロシア (+7)</option>
                        </select>

                        <input type="tel" id="t_phone" name="t_phone"
                               placeholder="電話番号を入力してください"
                               inputmode="tel" autocomplete="tel-national" required>
                    </div>

                    <p class="input-message">
                        国番号を選択し、電話番号を入力してください。国番号は電話番号に含めないでください。
                    </p>

                    <div class="phone-verification-send">
                        <button type="button" id="sendVerificationButton"
                                class="phone-verification-button"
                                onclick="sendVerificationCode()">認証番号発送</button>
                    </div>

                    <div id="verificationArea" class="phone-verification-area" hidden>
                        <label for="t_phone_verification">認証番号</label>

                        <div class="phone-verification-row">
                            <input type="text" id="t_phone_verification"
                                   placeholder="認証番号を入力してください"
                                   inputmode="numeric" maxlength="6"
                                   autocomplete="one-time-code">

                            <button type="button" class="phone-verification-button"
                                    onclick="confirmVerificationCode()">確認</button>
                        </div>

                        <p id="verificationMessage" class="input-message"></p>
                        <p id="demoCodeMessage" class="input-message"></p>
                    </div>

                    <p id="phoneMessage" class="input-message">電話番号の認証を行ってください。</p>
                </div>

                <div class="form-group">
                    <label for="t_region">地域</label>
                    <select id="t_region" name="t_region" required>
                        <option value="">地域を選択してください</option>
                        <option value="北海道地方">北海道地方</option>
                        <option value="東北地方">東北地方</option>
                        <option value="関東地方">関東地方</option>
                        <option value="中部地方">中部地方</option>
                        <option value="関西地方">関西地方</option>
                        <option value="中国地方">中国地方</option>
                        <option value="四国地方">四国地方</option>
                        <option value="九州・沖縄地方">九州・沖縄地方</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="t_prefecture">都道府県</label>
                    <select id="t_prefecture" name="t_prefecture" required disabled>
                        <option value="">先に地域を選択してください</option>
                    </select>
                </div>

			    <button type="submit"
			            class="member-submit">
			
			        新規会員登録
			
			    </button>
			
			</form>
			
			
			<%-- 로그인 화면 이동 --%>
			
			<form action="${pageContext.request.contextPath}/Member"
			      method="post"
			      class="member-login-form">
			
			    <input type="hidden"
			           name="t_gubun"
			           value="loginPage">
			
			    <p class="member-login-text">
			
			        すでにアカウントをお持ちですか？
			
			        <button type="submit"
			                class="member-login-button">
			
			            ログイン
			
			        </button>
			
			    </p>
			
			</form>
        </div>
    </section>
</main>

<jsp:include page="/common_footer.jsp"/>

<script>
const passwordInput = document.getElementById("t_password");
const passwordCheckInput = document.getElementById("t_password_check");
const passwordRule = document.getElementById("passwordRule");
const passwordMessage = document.getElementById("passwordMessage");
const idInput = document.getElementById("t_id");
const phoneInput = document.getElementById("t_phone");
const phoneCountryCode = document.getElementById("t_phone_country_code");
const phoneMessage = document.getElementById("phoneMessage");
const verificationInput = document.getElementById("t_phone_verification");

let idChecked = false;
let phoneVerified = false;
let generatedVerificationCode = "";
let verificationPhone = "";
let verificationCountryCode = "";

const prefectureData = {
    "北海道地方": ["北海道"],
    "東北地方": ["青森県", "岩手県", "宮城県", "秋田県", "山形県", "福島県"],
    "関東地方": ["東京都", "神奈川県", "埼玉県", "千葉県", "茨城県", "栃木県", "群馬県"],
    "中部地方": ["新潟県", "富山県", "石川県", "福井県", "山梨県", "長野県", "岐阜県", "静岡県", "愛知県"],
    "関西地方": ["三重県", "滋賀県", "京都府", "大阪府", "兵庫県", "奈良県", "和歌山県"],
    "中国地方": ["鳥取県", "島根県", "岡山県", "広島県", "山口県"],
    "四国地方": ["徳島県", "香川県", "愛媛県", "高知県"],
    "九州・沖縄地方": ["福岡県", "佐賀県", "長崎県", "熊本県", "大分県", "宮崎県", "鹿児島県", "沖縄県"]
};

document.getElementById("t_region").addEventListener("change", function() {
    const selectedRegion = this.value;
    const prefectureSelect = document.getElementById("t_prefecture");

    prefectureSelect.innerHTML = "";

    if (!selectedRegion || !prefectureData[selectedRegion]) {
        prefectureSelect.innerHTML = '<option value="">先に地域を選択してください</option>';
        prefectureSelect.disabled = true;
        return;
    }

    prefectureSelect.disabled = false;
    prefectureSelect.innerHTML = '<option value="">都道府県を選択してください</option>';

    prefectureData[selectedRegion].forEach(function(prefecture) {
        const option = document.createElement("option");
        option.value = prefecture;
        option.textContent = prefecture;
        prefectureSelect.appendChild(option);
    });
});

idInput.addEventListener("input", function() {
    idChecked = false;

    const idMessage = document.getElementById("idMessage");
    idMessage.textContent = "";
    idMessage.className = "input-message";
});

function checkId() {
    const id = idInput.value.trim();
    const idMessage = document.getElementById("idMessage");

    if (id.length < 5) {
        idMessage.textContent = "IDは5文字以上で入力してください。";
        idMessage.style.color = "#d66b75";
        idChecked = false;
        return;
    }

    idMessage.textContent = "ID重複確認機能は現在準備中です。";
    idMessage.style.color = "#d66b75";
    idChecked = false;
}

function checkPasswordRule() {
    const password = passwordInput.value;
    const lengthCheck = password.length >= 8;
    const specialCheck = /[!@#$%^&*(),.?":{}|<>_\-+=\[\]\/\\;'\`~]/.test(password);
    const isValid = lengthCheck && specialCheck;

    passwordInput.classList.remove("password-invalid", "password-valid");
    passwordRule.classList.remove("password-invalid", "password-valid");

    if (password.length === 0) {
        passwordRule.textContent = "8文字以上、記号を1つ以上含めてください。";
        checkPassword();
        return false;
    }

    if (!isValid) {
        passwordInput.classList.add("password-invalid");
        passwordRule.classList.add("password-invalid");

        let message = [];

        if (!lengthCheck) message.push("8文字以上");
        if (!specialCheck) message.push("記号を1つ以上");

        passwordRule.textContent = message.join("、") + "含めてください。";
    } else {
        passwordInput.classList.add("password-valid");
        passwordRule.classList.add("password-valid");
        passwordRule.textContent = "パスワードの条件を満たしています。";
    }

    checkPassword();
    return isValid;
}

function checkPassword() {
    const password = passwordInput.value;
    const passwordCheck = passwordCheckInput.value;

    passwordCheckInput.classList.remove("password-invalid", "password-valid");
    passwordMessage.classList.remove("password-invalid", "password-valid");

    if (passwordCheck.length === 0) {
        passwordMessage.textContent = "";
        return false;
    }

    if (password !== passwordCheck) {
        passwordCheckInput.classList.add("password-invalid");
        passwordMessage.classList.add("password-invalid");
        passwordMessage.textContent = "パスワードが一致しません。";
        return false;
    }

    passwordCheckInput.classList.add("password-valid");
    passwordMessage.classList.add("password-valid");
    passwordMessage.textContent = "パスワードが一致しています。";
    return true;
}

function normalizePhone(value) {
    return value.replace(/[\s\-().]/g, "");
}

function resetPhoneVerification() {
    phoneVerified = false;
    generatedVerificationCode = "";
    verificationPhone = "";
    verificationCountryCode = "";

    document.getElementById("verificationArea").hidden = true;
    verificationInput.value = "";
    verificationInput.classList.remove("password-invalid", "password-valid");

    document.getElementById("verificationMessage").textContent = "";
    document.getElementById("verificationMessage").className = "input-message";
    document.getElementById("demoCodeMessage").textContent = "";

    phoneInput.classList.remove("password-invalid", "password-valid");
    phoneMessage.className = "input-message";
    phoneMessage.textContent = "電話番号の認証を行ってください。";

    document.getElementById("sendVerificationButton").disabled = false;
    document.getElementById("sendVerificationButton").textContent = "認証番号発送";
}

function sendVerificationCode() {
    const phone = normalizePhone(phoneInput.value);

    if (!/^\d{5,15}$/.test(phone)) {
        phoneInput.classList.add("password-invalid");
        phoneMessage.className = "input-message password-invalid";
        phoneMessage.textContent = "電話番号は数字5～15桁で入力してください。";
        return;
    }

    resetPhoneVerification();

    generatedVerificationCode = String(Math.floor(100000 + Math.random() * 900000));
    verificationPhone = phone;
    verificationCountryCode = phoneCountryCode.value;

    document.getElementById("verificationArea").hidden = false;
    document.getElementById("demoCodeMessage").textContent =
        "デモ用認証番号：" + generatedVerificationCode + "（実際のSMSは送信されません）";

    phoneMessage.className = "input-message";
    phoneMessage.textContent = "認証番号を発行しました。番号を入力してください。";
    verificationInput.focus();
}

function confirmVerificationCode() {
    const enteredCode = verificationInput.value.trim();
    const verificationMessage = document.getElementById("verificationMessage");

    if (!generatedVerificationCode) {
        verificationMessage.className = "input-message password-invalid";
        verificationMessage.textContent = "先に認証番号を発行してください。";
        return;
    }

    if (normalizePhone(phoneInput.value) !== verificationPhone ||
        phoneCountryCode.value !== verificationCountryCode) {

        resetPhoneVerification();
        phoneMessage.className = "input-message password-invalid";
        phoneMessage.textContent = "電話番号が変更されました。もう一度認証番号を発行してください。";
        return;
    }

    if (!/^\d{6}$/.test(enteredCode)) {
        verificationInput.classList.add("password-invalid");
        verificationMessage.className = "input-message password-invalid";
        verificationMessage.textContent = "認証番号を6桁で入力してください。";
        return;
    }

    if (enteredCode === generatedVerificationCode) {
        phoneVerified = true;

        verificationInput.classList.remove("password-invalid");
        verificationInput.classList.add("password-valid");

        verificationMessage.className = "input-message password-valid";
        verificationMessage.textContent = "認証完了";

        phoneInput.classList.remove("password-invalid");
        phoneInput.classList.add("password-valid");

        phoneMessage.className = "input-message password-valid";
        phoneMessage.textContent = "電話番号の認証が完了しました。";

        document.getElementById("demoCodeMessage").textContent = "";
        document.getElementById("sendVerificationButton").disabled = true;
        document.getElementById("sendVerificationButton").textContent = "認証完了";
    } else {
        phoneVerified = false;

        verificationInput.classList.remove("password-valid");
        verificationInput.classList.add("password-invalid");

        verificationMessage.className = "input-message password-invalid";
        verificationMessage.textContent = "認証番号が一致しません。もう一度確認してください。";
    }
}

phoneInput.addEventListener("input", resetPhoneVerification);
phoneCountryCode.addEventListener("change", resetPhoneVerification);
passwordInput.addEventListener("input", checkPasswordRule);
passwordCheckInput.addEventListener("input", checkPassword);

function checkForm() {
    const id = idInput.value.trim();

    if (id.length < 5) {
        alert("IDは5文字以上で入力してください。");
        idInput.focus();
        return false;
    }

    if (!checkPasswordRule()) {
        alert("パスワードは8文字以上で、記号を1つ以上含めてください。");
        passwordInput.focus();
        return false;
    }

    if (!checkPassword()) {
        alert("パスワードが一致しません。");
        passwordCheckInput.focus();
        return false;
    }

    if (!phoneVerified ||
        normalizePhone(phoneInput.value) !== verificationPhone ||
        phoneCountryCode.value !== verificationCountryCode) {

        alert("電話番号の認証を完了してください。");
        phoneInput.focus();
        return false;
    }

    if (!idChecked) {
        alert("IDの重複確認を行ってください。");
        idInput.focus();
        return false;
    }

    phoneInput.value = normalizePhone(phoneInput.value);
    return true;
}
</script>

</body>
</html>