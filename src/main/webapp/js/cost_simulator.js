function calculateBudget(income, goal, costs) {

    var total = costs.reduce(
        function (sum, cost) {

            return sum + cost;

        }, 0
    );

    var balance = income - total;

    return {

        total: total,

        annual: total * 12,

        balance: balance,

        free: balance - goal,

        ratio: income > 0
            ? total / income * 100
            : null
    };
}


(function () {

    "use strict";


    var form =
        document.getElementById("budgetForm");

    if (!form) {
        return;
    }


    var inputs =
        form.querySelectorAll(
            "input[type=number]"
        );

    var rows =
        document.querySelectorAll(".sim-line");

    var fmt =
        new Intl.NumberFormat("ja-JP");


    // =====================================
    // 금액 표시
    // =====================================

    function yen(n) {

        return fmt.format(n) + " 円";
    }


    function put(id, text) {

        document.getElementById(id).textContent =
            text;
    }


    // =====================================
    // 실시간 계산
    // =====================================

    function draw() {

        var values = [];

        var valid = true;


        for (var i = 0; i < inputs.length; i++) {

            if (!inputs[i].validity.valid) {

                valid = false;
            }

            values.push(

                inputs[i].validity.valid
                ? Number(inputs[i].value)
                : 0

            );
        }


        var costs = values.slice(2);

        var r = calculateBudget(
            values[0],
            values[1],
            costs
        );


        // 총 생활비
        put("monthly", yen(r.total));

        // 연간 생활비
        put("yearly", yen(r.annual));

        // 남은 금액
        put("balance", yen(r.balance));

        // 저축 후 남는 금액
        put("free", yen(r.free));

        // 지출 비율
        put(

            "ratio",

            r.ratio === null
            ? "—"
            : r.ratio.toFixed(1) + "%"
        );


        // =====================================
        // 실시간 도넛 그래프
        // =====================================

        var parts = [];

        var start = 0;


        for (var j = 0; j < costs.length; j++) {

            var pct = r.total
                    ? costs[j] * 100 / r.total
                    : 0;

            rows[j].querySelector(
                "b"
            ).textContent = yen(costs[j]);

            rows[j].querySelector(
                "i"
            ).style.width = pct + "%";

            var color = rows[j].getAttribute(
                "data-color"
            );

            if (pct > 0) {

                parts.push(

                    color + " " +
                    start + "% " +
                    (start + pct) + "%"
                );
            }

            start += pct;
        }


        document.getElementById(
            "ring"
        ).style.background =

            parts.length
            ? "conic-gradient(" +
              parts.join(",") + ")"
            : "#edf3f7";


        // =====================================
        // 생활비 분석 메시지
        // =====================================

        var msg =
            document.getElementById("budgetStatus");

        msg.classList.toggle(
            "warn",
            !valid || r.free < 0
        );


        if (!valid) {

            msg.textContent =
                "入力エラーの項目は、" +
                "計算に含まれていません。";

        } else if (!values[0]) {

            msg.textContent =
                "手取り月収を入力すると、" +
                "収支を確認できます。";

        } else if (r.balance < 0) {

            msg.textContent =
                "毎月の赤字は " +
                yen(-r.balance) +
                " です。";

        } else if (r.free < 0) {

            msg.textContent =
                "貯金目標まであと " +
                yen(-r.free) +
                " です。";

        } else {

            msg.textContent =
                "貯金分を確保した後、" +
                yen(r.free) +
                " 残ります。";
        }
    }


    // =====================================
    // 입력 변경 감지
    // =====================================

    form.addEventListener(

        "input",

        function () {

            put(
                "editState",
                "未保存の変更があります"
            );

            draw();
        }
    );


    // =====================================
    // 기존 금액 복원
    // =====================================

    form.addEventListener(

        "reset",

        function () {

            setTimeout(function () {

                put(
                    "editState",
                    "表示時の金額に戻しました"
                );

                draw();

            }, 0);
        }
    );


    // 최초 실행
    draw();

})();