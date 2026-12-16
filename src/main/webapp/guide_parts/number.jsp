<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="adminOfficeName" value="${empty localData['admin.office.name'] ? '都道府県庁' : localData['admin.office.name']}"/>
<c:set var="adminOfficeUrl" value="${localData['admin.office.url']}"/>
<c:set var="adminImmigration" value="${empty localData['admin.immigration.name'] ? '管轄の出入国在留管理局' : localData['admin.immigration.name']}"/>
<div class="mynumber-guide">
<div class="nd-summary">
<h2>このページでわかること</h2>
<div>
<a href="#part1">
<b>✓</b>制度について</a>
<a href="#part2">
<b>✓</b>カードの利用</a>
<a href="#part3">
<b>✓</b>必要書類</a>
<a href="#part4">
<b>✓</b>申請方法</a>
<a href="#part5">
<b>✓</b>受取方法</a>
<a href="#part6">
<b>✓</b>注意事項</a>
</div>
</div>
<section id="part1">
<h2 class="nd-number">
<b>1</b>マイナンバーとは</h2>
<p>日本で住民登録をしている方に付与される12桁の個人番号です。外国人住民にも付与されます。</p>
<div class="mn-digits">
<small>個人番号（イメージ）</small>
<strong>XXXX XXXX XXXX</strong>
<b>12桁の個人番号</b>
</div>
<div class="mn-grid">
<div class="mn-panel">
<h3>マイナンバー</h3>
<p>住民登録によって付与される個人番号</p>
<small>原則として生涯同じ番号</small>
</div>
<div class="mn-panel blue">
<h3>マイナンバーカード</h3>
<p>顔写真・ICチップ付きの身分証明書</p>
<small>本人の申請によって交付</small>
</div>
</div>
</section>
<section id="part2">
<h2 class="nd-number">
<b>2</b>マイナンバーカードでできること</h2>
<div class="mn-grid">
<div class="mn-tile">
<svg viewBox="-2 -2 28 28" aria-hidden="true">
<path d="M3 4h18v16H3z M7 9h4 M7 13h4 M15 9h3 M15 13h3"/>
</svg>
<strong>本人確認</strong>
<small>公的な身分証明書</small>
</div>
<div class="mn-tile">
<svg viewBox="-2 -2 28 28" aria-hidden="true">
<path d="M3 10h18v11H3z M2 10l3-7h14l3 7 M9 21v-7h6v7"/>
</svg>
<strong>コンビニ交付</strong>
<small>対応自治体の住民票など</small>
</div>
<div class="mn-tile">
<svg viewBox="-2 -2 28 28" aria-hidden="true">
<path d="M12 21 3 12C-2 5 8 0 12 7c4-7 14-2 9 5z M6 12h4l2-4 2 7 2-3h3"/>
</svg>
<strong>健康保険証</strong>
<small>利用登録が必要</small>
</div>
<div class="mn-tile">
<svg viewBox="-2 -2 28 28" aria-hidden="true">
<path d="M2 3h20v14H2z M8 21h8 M12 17v4"/>
</svg>
<strong>オンライン申請</strong>
<small>行政手続き・確定申告など</small>
</div>
</div>
</section>
<section id="part3">
<h2 class="nd-number">
<b>3</b>申請に必要なもの</h2>
<table class="mn-docs">
<thead>
<tr>
<th>必要なもの</th>
<th>内容</th>
</tr>
</thead>
<tbody>
<tr>
<th scope="row">個人番号カード交付申請書</th>
<td>申請書ID・QRコードなど</td>
</tr>
<tr>
<th scope="row">顔写真</th>
<td>規定に合った証明写真</td>
</tr>
<tr>
<th scope="row">スマートフォンなど</th>
<td>オンライン申請の場合</td>
</tr>
<tr>
<th scope="row">本人確認書類</th>
<td>窓口での申請・受取時など</td>
</tr>
</tbody>
</table>
<div class="mn-note">交付申請書がない場合は、お住まいの市区町村の窓口にご相談ください。</div>
</section>
<section id="part4">
<h2 class="nd-number">
<b>4</b>申請方法</h2>
<div class="mn-grid">
<div class="mn-tile">
<svg viewBox="-2 -2 28 28" aria-hidden="true">
<path d="M6 2h12v20H6z M10 19h4"/>
</svg>
<strong>スマートフォン</strong>
<small>申請書のQRコードから申請</small>
</div>
<div class="mn-tile">
<svg viewBox="-2 -2 28 28" aria-hidden="true">
<path d="M2 3h20v14H2z M8 21h8 M12 17v4"/>
</svg>
<strong>パソコン</strong>
<small>申請書IDを入力して申請</small>
</div>
<div class="mn-tile">
<svg viewBox="-2 -2 28 28" aria-hidden="true">
<path d="M2 5h20v14H2z M2 5l10 8 10-8"/>
</svg>
<strong>郵送</strong>
<small>申請書に写真を貼って郵送</small>
</div>
<div class="mn-tile">
<svg viewBox="-2 -2 28 28" aria-hidden="true">
<path d="M3 6h5l2-3h4l2 3h5v15H3z M16 13a4 4 0 1 0-8 0 4 4 0 0 0 8 0"/>
</svg>
<strong>証明写真機</strong>
<small>対応する写真機から申請</small>
</div>
</div>
</section>
<section id="part5">
<h2 class="nd-number">
<b>5</b>申請から受取までの流れ</h2>
<ol class="mn-flow">
<li>
<strong>住民登録を行う</strong>
<p>市区町村の窓口で住所を登録する</p>
</li>
<li>
<strong>個人番号通知書を受け取る</strong>
<p>登録した住所に通知書が届く</p>
</li>
<li>
<strong>カードを申請する</strong>
<p>希望する申請方法を選ぶ</p>
</li>
<li>
<strong>交付通知書を受け取る</strong>
<p>交付準備が完了すると通知が届く</p>
</li>
<li>
<strong>カードを受け取る</strong>
<p>指定窓口で本人確認・暗証番号設定を行う</p>
</li>
</ol>
<div class="mn-panel blue">
<h3>${localRegionName}の受取窓口</h3>
<p>お住まいの市区町村が指定する交付窓口で受け取ります。交付通知書、在留カードなどの本人確認書類、その他指定された書類をご確認ください。</p>
<c:if test="${not empty localData['admin.office.url']}"><a href="${localData['admin.office.url']}" target="_blank" rel="noopener noreferrer">${localRegionName}公式サイト（市区町村の情報） ›</a></c:if>
</div>
</section>
<section id="part6">
<h2 class="nd-number">
<b>6</b>注意事項</h2>
<ul class="mn-note mn-check">
<li>個人番号をむやみに他人に教えないでください。</li>
<li>暗証番号は忘れないように管理しましょう。</li>
<li>住所や氏名が変わった場合は変更手続きが必要です。</li>
<li>在留期間を更新した場合は、カードの有効期限が切れる前に延長手続きを確認しましょう。</li>
<li>紛失した場合は速やかに利用停止の手続きを行いましょう。</li>
</ul>
</section>
<section class="nd-source">
<h2>参考・公式情報</h2>
<a href="https://www.digital.go.jp/" target="_blank" rel="noopener noreferrer">デジタル庁 ›</a>
<a href="https://www.kojinbango-card.go.jp/" target="_blank" rel="noopener noreferrer">マイナンバーカード総合サイト ›</a>
<c:if test="${not empty localData['admin.office.url']}"><a href="${localData['admin.office.url']}" target="_blank" rel="noopener noreferrer">${localRegionName} ›</a></c:if>
<small>情報確認日：未確認</small>
</section>
</div>
