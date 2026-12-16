<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
.check-guide .check-stop:not(.is-done) circle { fill: var(--stop-color, white); }
</style>
<div class="check-guide" id="settlement-check">
    <div class="check-progress">
        <div class="check-progress-head"><div><h2>新生活までの準備状況</h2><span id="check-count" aria-live="polite">0 / 8 項目完了</span></div><strong id="check-percent">0%</strong></div>
        <progress id="check-progress" max="8" value="0" aria-label="準備状況"></progress>
    </div>
    <div class="check-landscape">
        <svg viewBox="0 0 900 156" role="img" aria-label="新生活への道" xmlns="http://www.w3.org/2000/svg">
            <rect width="900" height="156" fill="white"/>
            <path d="M40 80 H860" fill="none" stroke="#91bdd6" stroke-width="2.5" stroke-dasharray="5 7" stroke-linecap="round"/>
            <g fill="#527e99" font-size="12" font-weight="bold"><text x="22" y="31">START</text><text x="878" y="31" text-anchor="end">新生活へ！</text></g>
            <path d="M24 48l19 7-19 7 4-7z" fill="#83b8d7"/><path d="M864 65V43q10-5 20 0v12q-10-5-20 0" fill="#a5c995" stroke="#789d69" stroke-width="1.5"/>
            <g class="check-stop" data-stop="home" transform="translate(90 80)"><circle r="19" style="--stop-color:#f8e1eb"/><text class="check-stop-number" y="5" text-anchor="middle">1</text><path class="check-stop-tick" d="M-7 0l5 5 9-11"/></g>
            <text x="90" y="119" text-anchor="middle" font-size="12" fill="#476b80">住まい</text>
            <g class="check-stop" data-stop="phone" transform="translate(193 80)"><circle r="19" style="--stop-color:#fcf0d5"/><text class="check-stop-number" y="5" text-anchor="middle">2</text><path class="check-stop-tick" d="M-7 0l5 5 9-11"/></g>
            <text x="193" y="119" text-anchor="middle" font-size="12" fill="#476b80">通信</text>
            <g class="check-stop" data-stop="bank" transform="translate(296 80)"><circle r="19" style="--stop-color:#e0eff9"/><text class="check-stop-number" y="5" text-anchor="middle">3</text><path class="check-stop-tick" d="M-7 0l5 5 9-11"/></g>
            <text x="296" y="119" text-anchor="middle" font-size="12" fill="#476b80">銀行口座</text>
            <g class="check-stop" data-stop="insurance" transform="translate(399 80)"><circle r="19" style="--stop-color:#e5efdb"/><text class="check-stop-number" y="5" text-anchor="middle">4</text><path class="check-stop-tick" d="M-7 0l5 5 9-11"/></g>
            <text x="399" y="119" text-anchor="middle" font-size="12" fill="#476b80">健康保険</text>
            <g class="check-stop" data-stop="move" transform="translate(502 80)"><circle r="19" style="--stop-color:#eee4f6"/><text class="check-stop-number" y="5" text-anchor="middle">5</text><path class="check-stop-tick" d="M-7 0l5 5 9-11"/></g>
            <text x="502" y="119" text-anchor="middle" font-size="12" fill="#476b80">転入届</text>
            <g class="check-stop" data-stop="residence" transform="translate(605 80)"><circle r="19" style="--stop-color:#e0eff9"/><text class="check-stop-number" y="5" text-anchor="middle">6</text><path class="check-stop-tick" d="M-7 0l5 5 9-11"/></g>
            <text x="605" y="119" text-anchor="middle" font-size="12" fill="#476b80">在留カード</text>
            <g class="check-stop" data-stop="number" transform="translate(708 80)"><circle r="19" style="--stop-color:#f8e1eb"/><text class="check-stop-number" y="5" text-anchor="middle">7</text><path class="check-stop-tick" d="M-7 0l5 5 9-11"/></g>
            <text x="708" y="119" text-anchor="middle" font-size="12" fill="#476b80">マイナンバー</text>
            <g class="check-stop" data-stop="office" transform="translate(811 80)"><circle r="19" style="--stop-color:#fcf0d5"/><text class="check-stop-number" y="5" text-anchor="middle">8</text><path class="check-stop-tick" d="M-7 0l5 5 9-11"/></g>
            <text x="811" y="119" text-anchor="middle" font-size="12" fill="#476b80">行政窓口</text>
        </svg>
        <p>※ 道のりは準備状況を表しています。手続きの順番を示すものではありません。</p>
    </div>
    <section class="check-group"><div class="check-group-head"><h2>定着ガイド</h2><span data-group="0">0 / 4 完了</span></div><div class="check-grid">
        <div class="check-card check-pink">
            <label class="check-card-label"><svg viewBox="-2 -2 28 28" aria-hidden="true"><path d="M3 11 12 3l9 8 M5 10v11h5v-7h4v7h5V10"/></svg><input type="checkbox" data-task="home" aria-label="住まい探しを確認済みにする"></label>
            <h3>住まい探し</h3><p>住居の確保・契約</p><span class="check-status">未確認</span>
            <c:url var="checkLink" value="/guide_detail.jsp"><c:param name="topic" value="home"/><c:param name="region" value="${localRegionKey}"/></c:url>
            <a href="${checkLink}">詳しいガイドを見る <span aria-hidden="true">›</span></a>
        </div>
        <div class="check-card check-yellow">
            <label class="check-card-label"><svg viewBox="-2 -2 28 28" aria-hidden="true"><path d="M6 2h12v20H6z M10 5h4 M11 19h2"/></svg><input type="checkbox" data-task="phone" aria-label="通信の契約を確認済みにする"></label>
            <h3>通信の契約</h3><p>携帯電話・インターネット</p><span class="check-status">未確認</span>
            <c:url var="checkLink" value="/guide_detail.jsp"><c:param name="topic" value="phone"/><c:param name="region" value="${localRegionKey}"/></c:url>
            <a href="${checkLink}">詳しいガイドを見る <span aria-hidden="true">›</span></a>
        </div>
        <div class="check-card check-blue">
            <label class="check-card-label"><svg viewBox="-2 -2 28 28" aria-hidden="true"><path d="M2 8 12 2l10 6z M4 21h16 M6 9v12 M12 9v12 M18 9v12"/></svg><input type="checkbox" data-task="bank" aria-label="銀行口座の開設を確認済みにする"></label>
            <h3>銀行口座の開設</h3><p>口座開設の準備</p><span class="check-status">未確認</span>
            <c:url var="checkLink" value="/guide_detail.jsp"><c:param name="topic" value="bank"/><c:param name="region" value="${localRegionKey}"/></c:url>
            <a href="${checkLink}">詳しいガイドを見る <span aria-hidden="true">›</span></a>
        </div>
        <div class="check-card check-green">
            <label class="check-card-label"><svg viewBox="-2 -2 28 28" aria-hidden="true"><path d="M12 21 3 12C-2 4 7 0 12 6c5-6 14-2 9 6z M8 12h8 M12 8v8"/></svg><input type="checkbox" data-task="insurance" aria-label="健康保険の加入を確認済みにする"></label>
            <h3>健康保険の加入</h3><p>加入先・必要書類の確認</p><span class="check-status">未確認</span>
            <c:url var="checkLink" value="/guide_detail.jsp"><c:param name="topic" value="insurance"/><c:param name="region" value="${localRegionKey}"/></c:url>
            <a href="${checkLink}">詳しいガイドを見る <span aria-hidden="true">›</span></a>
        </div>
    </div></section>
    <section class="check-group"><div class="check-group-head"><h2>行政手続き</h2><span data-group="1">0 / 4 完了</span></div><div class="check-grid">
        <div class="check-card check-purple">
            <label class="check-card-label"><svg viewBox="-2 -2 28 28" aria-hidden="true"><path d="M5 2h10l4 4v16H5z M15 2v5h4 M8 11h8 M8 15h8"/></svg><input type="checkbox" data-task="move" aria-label="転入届を確認済みにする"></label>
            <h3>転入届</h3><p>住所登録の手続き</p><span class="check-status">未確認</span>
            <c:url var="checkLink" value="/guide_detail.jsp"><c:param name="topic" value="move"/><c:param name="region" value="${localRegionKey}"/></c:url>
            <a href="${checkLink}">詳しいガイドを見る <span aria-hidden="true">›</span></a>
        </div>
        <div class="check-card check-blue">
            <label class="check-card-label"><svg viewBox="-2 -2 28 28" aria-hidden="true"><path d="M2 5h20v14H2z M5 15h6 M14 10h5 M14 15h5"/></svg><input type="checkbox" data-task="residence" aria-label="在留カードを確認済みにする"></label>
            <h3>在留カード</h3><p>在留期間・記載事項の確認</p><span class="check-status">未確認</span>
            <c:url var="checkLink" value="/guide_detail.jsp"><c:param name="topic" value="residence"/><c:param name="region" value="${localRegionKey}"/></c:url>
            <a href="${checkLink}">詳しいガイドを見る <span aria-hidden="true">›</span></a>
        </div>
        <div class="check-card check-pink">
            <label class="check-card-label"><svg viewBox="-2 -2 28 28" aria-hidden="true"><path d="M2 5h20v14H2z M5 10h14 M5 15h5 M14 15h5"/></svg><input type="checkbox" data-task="number" aria-label="マイナンバーを確認済みにする"></label>
            <h3>マイナンバー</h3><p>個人番号・カードの確認</p><span class="check-status">未確認</span>
            <c:url var="checkLink" value="/guide_detail.jsp"><c:param name="topic" value="number"/><c:param name="region" value="${localRegionKey}"/></c:url>
            <a href="${checkLink}">詳しいガイドを見る <span aria-hidden="true">›</span></a>
        </div>
        <div class="check-card check-yellow">
            <label class="check-card-label"><svg viewBox="-2 -2 28 28" aria-hidden="true"><path d="M2 8 12 2l10 6z M4 21h16 M6 9v12 M12 9v12 M18 9v12"/></svg><input type="checkbox" data-task="office" aria-label="行政窓口の確認を確認済みにする"></label>
            <h3>行政窓口の確認</h3><p>必要な手続きの窓口</p><span class="check-status">未確認</span>
            <c:url var="checkLink" value="/guide_detail.jsp"><c:param name="topic" value="office"/><c:param name="region" value="${localRegionKey}"/></c:url>
            <a href="${checkLink}">詳しいガイドを見る <span aria-hidden="true">›</span></a>
        </div>
    </div></section>
    <p class="check-note">※ 確認状況はこのブラウザに保存されます。必要な手続きは在留資格や生活状況によって異なります。</p>
    <p id="check-complete" hidden>すべての項目を確認しました。素敵な新生活を！</p>
    <div class="check-actions"><button type="button" id="check-reset">リセット</button></div>
</div>
<script>
(function () {
    var root = document.getElementById('settlement-check');
    var inputs = Array.from(root.querySelectorAll('input[data-task]'));
    var key = 'nhtk.checklist.${localRegionKey}.v1';
    var saved = [];
    try { var data = JSON.parse(localStorage.getItem(key) || '[]'); if (Array.isArray(data)) saved = data; } catch (e) {}
    inputs.forEach(function (input) { input.checked = saved.indexOf(input.dataset.task) !== -1; });
    function update() {
        var done = inputs.filter(function (input) { return input.checked; });
        inputs.forEach(function (input) {
            var card = input.closest('.check-card');
            card.classList.toggle('is-done', input.checked);
            card.querySelector('.check-status').textContent = input.checked ? '✓ 確認済み' : '未確認';
            root.querySelector('[data-stop="' + input.dataset.task + '"]').classList.toggle('is-done', input.checked);
        });
        root.querySelector('#check-count').textContent = done.length + ' / 8 項目完了';
        root.querySelector('#check-percent').textContent = Math.round(done.length / inputs.length * 100) + '%';
        root.querySelector('#check-progress').value = done.length;
        root.querySelector('#check-complete').hidden = done.length !== inputs.length;
        [0,1].forEach(function (n) { root.querySelector('[data-group="' + n + '"]').textContent = inputs.slice(n*4,n*4+4).filter(function (i) { return i.checked; }).length + ' / 4 完了'; });
        try { localStorage.setItem(key, JSON.stringify(done.map(function (i) { return i.dataset.task; }))); } catch (e) {}
    }
    inputs.forEach(function (input) { input.addEventListener('change', update); });
    root.querySelector('#check-reset').addEventListener('click', function () { if (window.confirm('確認状況をリセットしますか？')) { inputs.forEach(function (i) { i.checked = false; }); update(); } });
    update();
})();
</script>
