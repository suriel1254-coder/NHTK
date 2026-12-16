<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="adminOfficeName" value="${empty localData['admin.office.name'] ? '都道府県庁' : localData['admin.office.name']}"/>
<c:set var="adminOfficeUrl" value="${localData['admin.office.url']}"/>
<c:set var="adminImmigration" value="${empty localData['admin.immigration.name'] ? '管轄の出入国在留管理局' : localData['admin.immigration.name']}"/>
<div class="insurance-guide">
    <div class="nd-summary">
        <h2>このページでわかること</h2>
        <div>
            <a href="#part1"><b>✓</b>保険制度</a><a href="#part2"><b>✓</b>保険の種類</a><a href="#part3"><b>✓</b>加入対象</a><a href="#part4"><b>✓</b>必要書類</a><a href="#part5"><b>✓</b>加入手続き</a><a href="#part6"><b>✓</b>注意事項</a>
        </div>
    </div>
    <section id="part1">
        <h2 class="nd-number"><b>1</b>日本の健康保険制度</h2>
        <p>日本では、公的医療保険の加入対象となる方は、外国籍の方も含めて加入する必要があります。</p>
        <div class="ins-cost">
            <svg viewBox="0 0 120 120" role="img" aria-label="自己負担30%、保険給付70%"><circle cx="60" cy="60" r="45" fill="none" stroke="#dcebdc" stroke-width="20"/><circle cx="60" cy="60" r="45" fill="none" stroke="#79ad91" stroke-width="20" stroke-dasharray="84.82 282.74" transform="rotate(-90 60 60)"/><text x="60" y="58" text-anchor="middle" font-size="23" font-weight="bold" fill="#426d55">30%</text><text x="60" y="74" text-anchor="middle" font-size="10" fill="#426d55">自己負担</text></svg>
            <div><h3>医療費の負担割合（一般的な成人の場合）</h3><p><span class="ins-dot"></span>自己負担：30%</p><p><span class="ins-dot pale"></span>保険給付：70%</p><small>年齢・所得などによって異なります。保険適用外の診療は対象外です。</small></div>
        </div>
    </section>
    <section id="part2">
        <h2 class="nd-number"><b>2</b>健康保険の種類</h2>
        <div class="ins-pair">
            <div class="ins-card work"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 22V3h13v19M16 10h5v12M1 22h22M7 7h2m3 0h1M7 11h2m3 0h1M7 15h2m3 0h1M8 22v-4h4v4"/></svg><h3>健康保険</h3><p>勤務先の健康保険</p><dl><dt>主な対象者</dt><dd>加入条件を満たす会社員など</dd><dt>手続き</dt><dd>勤務先を通じて行う</dd><dt>保険料</dt><dd>原則として勤務先と本人が負担</dd></dl></div>
            <div class="ins-card"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2 8 12 2l10 6H2zM5 10v10m7-10v10m7-10v10M2 22h20"/></svg><h3>国民健康保険</h3><p>市区町村などの健康保険</p><dl><dt>主な対象者</dt><dd>他の公的医療保険に加入していない対象者</dd><dt>手続き</dt><dd>住所地の市区町村などで行う</dd><dt>保険料</dt><dd>所得や世帯の状況などに応じて負担</dd></dl></div>
        </div>
    </section>
    <section id="part3">
        <h2 class="nd-number"><b>3</b>加入対象の確認</h2>
        <div class="ins-tree">
            <div class="ins-question">勤務先の健康保険の加入条件を満たしていますか？</div>
            <div class="ins-branches">
                <div><span class="ins-arrow">はい ↓</span><div class="ins-result work"><strong>健康保険</strong><small>勤務先で手続き</small></div></div>
                <div><span class="ins-arrow">いいえ ↓</span><div class="ins-question">他の公的医療保険の対象ですか？<small>家族の扶養・後期高齢者医療制度など</small></div><div class="ins-branches"><div><span class="ins-arrow">はい ↓</span><div class="ins-result work"><strong>該当する保険</strong><small>加入先に確認</small></div></div><div><span class="ins-arrow">いいえ ↓</span><div class="ins-result"><strong>国民健康保険</strong><small>住所地の窓口で資格を確認</small></div></div></div></div>
            </div>
            <small>※ 短期滞在など、在留資格や在留期間によって対象外となる場合があります。</small>
        </div>
    </section>
    <section id="part4">
        <h2 class="nd-number"><b>4</b>加入に必要な書類</h2>
        <p>${localRegionName}で国民健康保険に加入する際の主な書類の例です。</p>
        <table class="ins-docs"><thead><tr><th>書類</th><th>用途</th></tr></thead><tbody><tr><th>在留カード</th><td>本人確認・在留資格の確認</td></tr><tr><th>パスポート</th><td>在留状況の確認（必要な場合）</td></tr><tr><th>マイナンバー確認書類</th><td>個人番号の確認</td></tr><tr><th>健康保険資格喪失証明書</th><td>退職などで以前の健康保険を脱退した場合</td></tr></tbody></table>
        <div class="ins-note">必要書類は加入理由や市区町村によって異なります。事前に住所地の担当窓口へ確認してください。</div>
    </section>
    <section id="part5">
        <h2 class="nd-number"><b>5</b>加入手続きの流れ</h2>
        <div class="ins-pair"><div class="ins-card work"><h3>勤務先の健康保険</h3><ol class="ins-flow"><li>勤務先に加入条件を確認</li><li>必要書類を勤務先に提出</li><li>勤務先が加入手続きを行う</li><li>資格情報を確認する</li></ol></div><div class="ins-card"><h3>国民健康保険</h3><ol class="ins-flow"><li>加入資格・必要書類を確認</li><li>住所地の市区町村に届出</li><li>資格情報を確認する</li><li>保険料を納付する</li></ol></div></div>
    </section>
    <section id="part6">
        <h2 class="nd-number"><b>6</b>注意事項</h2>
        <div class="ins-note ins-warnings"><div><strong>14日以内の届出</strong><p>国民健康保険の加入・脱退が必要になった場合は、原則14日以内に届け出ましょう。</p></div><div><strong>保険料の支払い</strong><p>納付期限を守り、支払いが難しい場合は担当窓口に相談しましょう。</p></div><div><strong>医療機関を受診するとき</strong><p>マイナ保険証または資格確認書を提示しましょう。</p></div><div><strong>就職・退職・引っ越し</strong><p>保険の切り替えや住所変更の手続きを確認しましょう。</p></div></div>
    </section>
    <section class="nd-source"><h2>参考・公式情報</h2><p>最新の加入条件・必要書類は住所地の市区町村または加入先にご確認ください。</p><c:if test="${not empty localData['admin.health.url']}"><a href="${localData['admin.health.url']}" target="_blank" rel="noopener noreferrer">${localData['admin.health.name']}（公式サイト） ›</a></c:if><a href="https://www.mhlw.go.jp/" target="_blank" rel="noopener noreferrer">厚生労働省（公式サイト） ›</a><a href="https://www.nenkin.go.jp/" target="_blank" rel="noopener noreferrer">日本年金機構（公式サイト） ›</a><small>情報確認日：未確認</small></section>
</div>
