<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="adminOfficeName" value="${empty localData['admin.office.name'] ? '都道府県庁' : localData['admin.office.name']}"/>
<c:set var="adminOfficeUrl" value="${localData['admin.office.url']}"/>
<c:set var="adminImmigration" value="${empty localData['admin.immigration.name'] ? '管轄の出入国在留管理局' : localData['admin.immigration.name']}"/>
<div class="move-guide">
    <div class="nd-summary">
        <h2>このページでわかること</h2>
        <div>
            <a href="#move1"><b>✓</b>転入届とは</a>
            <a href="#move2"><b>✓</b>届出の対象</a>
            <a href="#move3"><b>✓</b>必要書類</a>
            <a href="#move4"><b>✓</b>手続きの流れ</a>
            <a href="#move5"><b>✓</b>届出先</a>
            <a href="#move6"><b>✓</b>注意事項</a>
        </div>
    </div>
    <section id="move1">
        <h2 class="nd-number"><b>1</b>転入届とは</h2>
        <p>海外や他の市区町村から引っ越してきた際に、新しい住所を登録する手続きです。</p>
        <div class="move-deadline">
            <svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M7 2v6 M17 2v6 M3 10h18 M12 13v4l3 1"/></svg>
            <span>届出期限</span><strong>14日以内</strong><span>新しい住所に住み始めた日から</span>
        </div>
    </section>
    <section id="move2">
        <h2 class="nd-number"><b>2</b>届出の対象</h2>
        <div class="move-pair">
            <div class="move-card"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M22 3 2 10l8 3 3 9 9-19z M10 13 22 3"/></svg><h3>海外からの転入</h3><p>日本に入国し、新しく住所を登録する中長期在留者など。</p></div>
            <div class="move-card domestic"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2 5h13v13H2z M15 10h4l3 4v4h-7"/><circle cx="6" cy="19" r="2"/><circle cx="18" cy="19" r="2"/></svg><h3>国内からの転入</h3><p>他の市区町村から${localRegionName}の市区町村へ引っ越してきた方。</p></div>
        </div>
    </section>
    <section id="move3">
        <h2 class="nd-number"><b>3</b>必要書類</h2>
        <table class="move-docs"><thead><tr><th>書類</th><th>海外から</th><th>国内から</th></tr></thead><tbody>
            <tr><th scope="row">在留カード</th><td>原則必要</td><td>原則必要</td></tr>
            <tr><th scope="row">パスポート</th><td>原則必要</td><td>必要に応じて</td></tr>
            <tr><th scope="row">転出証明書</th><td>―</td><td>原則必要（特例あり）</td></tr>
            <tr><th scope="row">マイナンバーカード</th><td>所持者</td><td>所持者</td></tr>
        </tbody></table>
        <div class="move-note">※ 在留カードが後日交付される場合は、その旨が記載されたパスポートを持参してください。世帯の状況や届出方法により追加書類が必要な場合があります。</div>
    </section>
    <section id="move4">
        <h2 class="nd-number"><b>4</b>手続きの流れ</h2>
        <ol class="move-flow">
            <li><strong>新しい住所が決まる</strong><p>実際に住み始めた日を確認します。</p></li>
            <li><strong>必要書類を準備する</strong><p>国内転入の場合は、旧住所の転出手続きも確認します。</p></li>
            <li><strong>市区町村の窓口へ行く</strong><p>新住所を管轄する役所の受付時間を確認します。</p></li>
            <li><strong>転入届を提出する</strong><p>本人確認書類などを提示し、住所登録を行います。</p></li>
            <li><strong>住民登録の完了</strong><p>在留カードの住所記載や関連手続きも確認します。</p></li>
        </ol>
    </section>
    <section id="move5">
        <h2 class="nd-number"><b>5</b>届出先</h2>
        <div class="move-office"><h3>お住まいの市区町村の役所</h3><p>${localRegionName}の居住地を管轄する区役所・市役所・町村役場で手続きを行います。${adminOfficeName}ではなく、住所地の自治体に届け出ます。</p><c:if test="${not empty localData['admin.office.url']}"><a href="${localData['admin.office.url']}" target="_blank" rel="noopener noreferrer">${localRegionName}公式サイト（市区町村の情報を確認） ›</a></c:if></div>
    </section>
    <section id="move6">
        <h2 class="nd-number"><b>6</b>注意事項</h2>
        <ul class="move-note move-check"><li>届出期限を守りましょう。</li><li>同一市区町村内の引っ越しは転居届となります。</li><li>国民健康保険やマイナンバーカードなどの関連手続きも確認しましょう。</li><li>必要書類・受付時間は各自治体に確認してください。</li></ul>
    </section>
    <section class="nd-source">
        <h2>参考・公式情報</h2>
        <a href="https://www.moj.go.jp/isa/" target="_blank" rel="noopener noreferrer">出入国在留管理庁 ›</a>
        <a href="https://www.digital.go.jp/" target="_blank" rel="noopener noreferrer">デジタル庁 ›</a>
        <c:if test="${not empty localData['admin.office.url']}"><a href="${localData['admin.office.url']}" target="_blank" rel="noopener noreferrer">${localRegionName} ›</a></c:if>
        <small>情報確認日：未確認</small>
    </section>
</div>
