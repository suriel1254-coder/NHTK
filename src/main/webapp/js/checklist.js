(function () {

    "use strict";


    /* ========================================
       1. 기본 요소 불러오기
    ======================================== */

    var form =
        document.querySelector(".check-form");

    if (!form || !window.fetch || !window.URLSearchParams) {
        return;
    }

    var reset =
        document.querySelector(".check-reset-area form");

    var cards =
        form.querySelectorAll(".check-card");

    var boxes =
        form.querySelectorAll('input[type="checkbox"]');

    var side =
        document.querySelectorAll(".check-side-link");

    var steps =
        document.querySelectorAll(".journey-circle");

    var groups =
        form.querySelectorAll(
            ".check-section-heading > span"
        );

    var progress =
        document.querySelector(".check-progress");

    var track =
        progress.querySelector(".progress-track");

    var fill =
        track.querySelector(".progress-fill");

    var save =
        form.querySelector(".check-save");

    var note =
        form.querySelector(".check-actions p");

    var status =
        document.querySelector(".check-message");

    var goal =
        document.querySelector(".check-celebration");

    var member =
        !!document.querySelector(
            ".check-account-notice"
        );


    /* ========================================
       2. 저장 메시지 영역 생성
    ======================================== */

    if (!status) {

        status = document.createElement("div");

        status.className = "check-message";

        progress.after(status);
    }

    status.setAttribute("role", "status");


    /* ========================================
       3. 전체 완료 메시지 생성
    ======================================== */

    if (!goal) {

        goal = document.createElement("div");

        goal.className = "check-celebration";

        goal.textContent =
            "すべての準備が完了しました！" +
            "日本での新生活を応援しています。";

        status.after(goal);
    }


    /* ========================================
       4. 실시간 진행률 계산
    ======================================== */

    function render() {

        var total = 0;

        var counts = [0, 0];

        var sizes = [0, 0];


        for (var i = 0; i < cards.length; i++) {

            var card = cards[i];

            var size = card.querySelectorAll(
                'input[type="checkbox"]'
            ).length;

            var n = card.querySelectorAll(
                'input:checked'
            ).length;


            // 출국 전과 입국 후 구분
            var group = i < 4 ? 0 : 1;

            total += n;

            counts[group] += n;

            sizes[group] += size;


            // ====================================
            // 카드별 완료 개수 변경
            // ====================================

            card.querySelector(
                ".check-card-count"
            ).textContent = n + " / " + size;


            // ====================================
            // 사이드바 완료 개수 변경
            // ====================================

            side[i].querySelector(
                ".side-count"
            ).textContent = n + "/" + size;


            // ====================================
            // 상단 준비 과정 변경
            // ====================================

            steps[i].className = "journey-circle " +
                (
                    n === size
                    ? "done"
                    : side[i].querySelector(
                        ".side-number"
                      ).classList[1]
                );

            steps[i].textContent =
                n === size ? "✓" : String(i + 1);
        }


        // ========================================
        // 출국 전 / 입국 후 완료 개수
        // ========================================

        for (var j = 0; j < groups.length; j++) {

            groups[j].textContent =
                counts[j] + " / " +
                sizes[j] + " 完了";
        }


        // ========================================
        // 전체 퍼센트 계산
        // ========================================

        var percent = Math.round(
            total * 100 / boxes.length
        );


        // 퍼센트 표시
        progress.querySelector(
            "strong"
        ).textContent = percent + "%";


        // 전체 완료 개수
        progress.querySelector(
            "p"
        ).textContent =
            total + " / " +
            boxes.length + " 項目完了";


        // 진행률 바 변경
        track.setAttribute(
            "aria-valuenow",
            percent
        );

        fill.style.width = percent + "%";


        // 전체 완료 메시지 표시
        goal.hidden = total !== boxes.length;
    }


    /* ========================================
       5. 자동 저장 상태 변수
    ======================================== */

    var busy = false;

    var pending = null;

    var dirty = false;

    var expired = false;


    /* ========================================
       6. 저장 상태 메시지
    ======================================== */

    function message(text, error) {

        status.textContent = text;

        note.textContent = text;

        status.classList.toggle(
            "save-error",
            error
        );

        note.classList.toggle(
            "save-error",
            error
        );
    }


    /* ========================================
       7. 자동 저장 대기 처리
    ======================================== */

    function queue(action) {

        if (expired) {
            return;
        }

        dirty = true;

        pending = action;

        message("保存中…", false);

        save.textContent = "保存中…";

        save.disabled = true;

        send();
    }


    /* ========================================
       8. Servlet 자동 저장 요청
    ======================================== */

    function send() {

        if (busy || !pending) {
            return;
        }

        busy = true;

        var action = pending;

        pending = null;


        // 현재 체크박스 상태 수집
        var body = new URLSearchParams(
            new FormData(form)
        );

        body.set("t_gubun", action);


        // POST 방식으로 Servlet 호출
        fetch(form.action, {

            method: "POST",

            headers: {
                "X-Checklist": "auto"
            },

            credentials: "same-origin",

            keepalive: true,

            body: body

        })

        .then(function (res) {

            // 세션 만료 또는 계정 변경
            if (res.status === 409) {

                expired = true;
            }


            // 저장 실패
            if (res.status !== 204) {

                throw new Error("save");
            }


            busy = false;


            // 저장 중 추가 변경이 발생한 경우
            if (pending) {

                send();

                return;
            }


            dirty = false;


            // 회원 / 비회원 저장 메시지
            message(

                member
                ? "アカウントに保存しました。"
                : "一時保存しました。",

                false

            );

            save.textContent = "保存済み";
        })


        .catch(function () {

            busy = false;

            pending = null;


            // 로그인 상태 변경
            if (expired) {

                message(
                    "ログイン状態が変わりました。" +
                    "メイン画面から開き直してください。",
                    true
                );

                save.textContent =
                    "保存できません";

                return;
            }


            // 네트워크 또는 DB 오류
            message(
                "保存を確認できません。" +
                "選択内容を確認して再保存してください。",
                true
            );

            save.disabled = false;

            save.textContent = "再保存";
        });
    }


    /* ========================================
       9. 체크박스 실시간 변경
    ======================================== */

    form.addEventListener(
        "change",

        function (event) {

            if (event.target.type !== "checkbox") {
                return;
            }

            // 실시간 화면 변경
            render();

            // 자동 저장
            queue("save");
        }
    );


    /* ========================================
       10. 저장 실패 시 재저장
    ======================================== */

    form.addEventListener(
        "submit",

        function (event) {

            event.preventDefault();

            queue("save");
        }
    );


    /* ========================================
       11. 전체 초기화
    ======================================== */

    reset.addEventListener(
        "submit",

        function (event) {

            event.preventDefault();

            if (expired) {
                return;
            }


            // 모든 체크박스 해제
            for (var i = 0; i < boxes.length; i++) {

                boxes[i].checked = false;
            }


            // 초기화 확인 영역 닫기
            reset.parentNode.open = false;


            // 진행률 초기화
            render();


            // DB 또는 세션 초기화
            queue("reset");
        }
    );


    /* ========================================
       12. 저장되지 않은 상태에서 이탈 방지
    ======================================== */

    window.addEventListener(
        "beforeunload",

        function (event) {

            if (!dirty || expired) {
                return;
            }

            event.preventDefault();

            event.returnValue = "";
        }
    );


    /* ========================================
       13. 최초 화면 실행
    ======================================== */

    render();

    save.disabled = true;

    save.textContent = "自動保存";


    note.textContent = member

        ? "変更は自動保存されます。"

        : "このセッション中のみ自動保存されます。";


    if (!status.textContent.trim()) {

        status.textContent = note.textContent;
    }

})();