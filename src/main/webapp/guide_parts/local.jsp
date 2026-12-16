<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="local-guide" id="local-guide">
<div class="local-cover"><div><small><c:out value="${localData.cover}" default="LIVING GUIDE"/></small><h2><c:out value="${localRegionName}"/>で暮らす。</h2><p>移動、医療、公共サービスを目的別に探せます。</p></div><c:choose><c:when test="${not empty localData.image}"><img src="<c:url value='${localData.image}'/>" alt="<c:out value='${localRegionName}'/>の風景"></c:when><c:otherwise><div style="display:grid;place-items:center;min-height:120px;">写真準備中</div></c:otherwise></c:choose></div>
<c:if test="${empty localData.name}"><div class="nd-source">地域別情報は準備中です。全国共通の情報をご利用ください。</div></c:if>
<div class="local-tabs" role="tablist" aria-label="生活情報カテゴリー">
<button type="button" class="local-tone-0" role="tab" id="local-tab-0" aria-controls="local-panel-0" aria-selected="true" tabindex="0"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 3h14v15H5z M5 10h14 M8 18l-3 4 M16 18l3 4 M8 15h1 M15 15h1"/></svg><strong>交通機関</strong><small>TRANSPORT</small></button>
<button type="button" class="local-tone-1" role="tab" id="local-tab-1" aria-controls="local-panel-1" aria-selected="false" tabindex="-1"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 6h14 M9 6V3h6v3 M7 6l1 15h8l1-15 M10 10v7 M14 10v7"/></svg><strong>ごみ出しルール</strong><small>RECYCLING</small></button>
<button type="button" class="local-tone-2" role="tab" id="local-tab-2" aria-controls="local-panel-2" aria-selected="false" tabindex="-1"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 5h18v16H3z M12 8v10 M7 13h10"/></svg><strong>医療機関</strong><small>HEALTHCARE</small></button>
<button type="button" class="local-tone-3" role="tab" id="local-tab-3" aria-controls="local-panel-3" aria-selected="false" tabindex="-1"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 2l9 4v7c0 5-9 9-9 9s-9-4-9-9V6z M12 7v6 M12 16v1"/></svg><strong>防災・緊急時</strong><small>SAFETY</small></button>
<button type="button" class="local-tone-4" role="tab" id="local-tab-4" aria-controls="local-panel-4" aria-selected="false" tabindex="-1"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 9h18l-2 12H5z M8 9l4-6 4 6 M9 13v4 M15 13v4"/></svg><strong>生活施設</strong><small>DAILY LIFE</small></button>
<button type="button" class="local-tone-5" role="tab" id="local-tab-5" aria-controls="local-panel-5" aria-selected="false" tabindex="-1"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 4h18v13H10l-5 4v-4H3z M7 9h10 M7 13h7"/></svg><strong>生活支援</strong><small>SUPPORT</small></button>
</div>
<div class="local-panel local-tone-0" role="tabpanel" id="local-panel-0" aria-labelledby="local-tab-0" tabindex="0"><div class="local-panel-head"><small>TRANSPORT</small><h2>交通機関</h2></div>
<c:if test="${not empty localData['cat0.item1.title']}"><div class="local-item"><span>01</span><div><h3><c:out value="${localData['cat0.item1.title']}"/></h3><p><c:out value="${localData['cat0.item1.body']}"/></p></div></div></c:if>
<div class="local-item"><span>02</span><div><h3>通勤・通学定期券</h3><p>利用区間と期間を決め、鉄道会社の定期券売場や対応アプリで購入します。通学定期券には学校の証明書などが必要です。複数社を利用する場合は連絡定期券の対象区間を確認できます。</p></div></div>
<c:if test="${not empty localData['cat0.item3.title']}"><div class="local-item"><span>03</span><div><h3><c:out value="${localData['cat0.item3.title']}"/></h3><p><c:out value="${localData['cat0.item3.body']}"/></p></div></div></c:if>
<div class="local-item"><span>04</span><div><h3>遅延証明書・運行情報</h3><p>遅延証明書は各鉄道会社の公式サイトから取得できる場合があります。運休時の振替輸送は乗車券の種類によって対象が異なります。</p></div></div>
<div class="local-item"><span>05</span><div><h3>自転車駐車場</h3><p>駅周辺の駐輪場には一時利用と定期利用があります。住所地または駅所在地の自治体サイトで空き状況や申込方法を調べられます。</p></div></div>
<div class="nd-source"><h3>参考・公式情報</h3><c:if test="${not empty localData['cat0.link0.url']}"><a href="<c:out value="${localData['cat0.link0.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat0.link0.label']}"/></a></c:if><c:if test="${not empty localData['cat0.link1.url']}"><a href="<c:out value="${localData['cat0.link1.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat0.link1.label']}"/></a></c:if><c:if test="${not empty localData['cat0.link2.url']}"><a href="<c:out value="${localData['cat0.link2.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat0.link2.label']}"/></a></c:if><small>情報確認日：未確認</small></div></div>
<div class="local-panel local-tone-1" role="tabpanel" id="local-panel-1" aria-labelledby="local-tab-1" tabindex="0" hidden><div class="local-panel-head"><small>RECYCLING</small><h2>ごみ出しルール</h2></div>
<c:if test="${not empty localData['cat1.item1.title']}"><div class="local-item"><span>01</span><div><h3><c:out value="${localData['cat1.item1.title']}"/></h3><p><c:out value="${localData['cat1.item1.body']}"/></p></div></div></c:if>
<div class="local-item"><span>02</span><div><h3>粗大ごみの申込み</h3><p>自治体の受付サイトまたは電話で品目・大きさを伝え、収集日と料金を確認します。処理券方式の場合は指定販売店で購入し、指定場所に出します。</p></div></div>
<div class="local-item"><span>03</span><div><h3>家電４品目</h3><p>エアコン、テレビ、冷蔵庫・冷凍庫、洗濯機・衣類乾燥機は家電リサイクル法の対象です。購入店や買替店、自治体の案内する回収方法を利用します。</p></div></div>
<div class="local-item"><span>04</span><div><h3>引越し時の大量ごみ</h3><p>通常収集に出せない量の場合は自治体に相談し、必要に応じて許可を受けた収集業者に依頼します。無許可の回収業者は避けましょう。</p></div></div>
<div class="nd-source"><h3>参考・公式情報</h3><c:if test="${not empty localData['cat1.link0.url']}"><a href="<c:out value="${localData['cat1.link0.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat1.link0.label']}"/></a></c:if><a href="https://www.rkc.aeha.or.jp/" target="_blank" rel="noopener noreferrer">家電リサイクル券センター ↗</a><c:if test="${not empty localData['cat1.link2.url']}"><a href="<c:out value="${localData['cat1.link2.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat1.link2.label']}"/></a></c:if><small>情報確認日：未確認</small></div></div>
<div class="local-panel local-tone-2" role="tabpanel" id="local-panel-2" aria-labelledby="local-tab-2" tabindex="0" hidden><div class="local-panel-head"><small>HEALTHCARE</small><h2>医療機関</h2></div>
<div class="local-item"><span>01</span><div><h3>夜間・休日の受診先</h3><p>医療情報ネットでお住まいの都道府県を指定し、現在診療中の施設や休日夜間対応の施設を検索できます。受診前に電話で受付状況を確認してください。</p></div></div>
<c:if test="${not empty localData['cat2.item2.title']}"><div class="local-item"><span>02</span><div><h3><c:out value="${localData['cat2.item2.title']}"/></h3><p><c:out value="${localData['cat2.item2.body']}"/></p></div></div></c:if>
<div class="local-item"><span>03</span><div><h3>大病院の紹介状</h3><p>対象となる大病院では紹介状なしの初診時に通常の診療費とは別に特別料金がかかる場合があります。病院の料金案内を確認してください。</p></div></div>
<c:if test="${not empty localData['cat2.item4.title']}"><div class="local-item"><span>04</span><div><h3><c:out value="${localData['cat2.item4.title']}"/></h3><p><c:out value="${localData['cat2.item4.body']}"/></p></div></div></c:if>
<div class="nd-source"><h3>参考・公式情報</h3><a href="https://www.iryou.teikyouseido.mhlw.go.jp/" target="_blank" rel="noopener noreferrer">医療情報ネット ↗</a><c:if test="${not empty localData['cat2.link1.url']}"><a href="<c:out value="${localData['cat2.link1.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat2.link1.label']}"/></a></c:if><c:if test="${not empty localData['cat2.link2.url']}"><a href="<c:out value="${localData['cat2.link2.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat2.link2.label']}"/></a></c:if><small>情報確認日：未確認</small></div></div>
<div class="local-panel local-tone-3" role="tabpanel" id="local-panel-3" aria-labelledby="local-tab-3" tabindex="0" hidden><div class="local-panel-head"><small>SAFETY</small><h2>防災・緊急時</h2></div>
<div class="local-item"><span>01</span><div><h3>住所から災害リスクを調べる</h3><p>国のハザードマップポータルで洪水・土砂災害などの危険区域を確認できます。</p></div></div>
<div class="local-item"><span>02</span><div><h3>避難場所と避難所</h3><p>避難場所は災害の危険から逃れる場所、避難所は自宅で生活できない場合に滞在する施設です。災害の種類に応じた指定先を確認してください。</p></div></div>
<c:if test="${not empty localData['cat3.item3.title']}"><div class="local-item"><span>03</span><div><h3><c:out value="${localData['cat3.item3.title']}"/></h3><p><c:out value="${localData['cat3.item3.body']}"/></p></div></div></c:if>
<div class="local-item"><span>04</span><div><h3>災害時の安否確認</h3><p>災害用伝言ダイヤル171は提供開始時に利用できます。録音は171の後に1、再生は2を選び、案内に従って電話番号を入力します。</p></div></div><div class="local-emergency"><div>警察<strong>110</strong></div><div>消防・救急<strong>119</strong></div><c:if test="${localRegionKey eq 'tokyo'}"><div>救急相談<strong>#7119</strong></div></c:if><div>災害用伝言<strong>171</strong></div></div>
<div class="nd-source"><h3>参考・公式情報</h3><c:if test="${not empty localData['cat3.link0.url']}"><a href="<c:out value="${localData['cat3.link0.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat3.link0.label']}"/></a></c:if><a href="https://disaportal.gsi.go.jp/" target="_blank" rel="noopener noreferrer">ハザードマップポータル ↗</a><c:if test="${not empty localData['cat3.link2.url']}"><a href="<c:out value="${localData['cat3.link2.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat3.link2.label']}"/></a></c:if><small>情報確認日：未確認</small></div></div>
<div class="local-panel local-tone-4" role="tabpanel" id="local-panel-4" aria-labelledby="local-tab-4" tabindex="0" hidden><div class="local-panel-head"><small>DAILY LIFE</small><h2>生活施設</h2></div>
<c:if test="${not empty localData['cat4.item1.title']}"><div class="local-item"><span>01</span><div><h3><c:out value="${localData['cat4.item1.title']}"/></h3><p><c:out value="${localData['cat4.item1.body']}"/></p></div></div></c:if>
<c:if test="${not empty localData['cat4.item2.title']}"><div class="local-item"><span>02</span><div><h3><c:out value="${localData['cat4.item2.title']}"/></h3><p><c:out value="${localData['cat4.item2.body']}"/></p></div></div></c:if>
<div class="local-item"><span>03</span><div><h3>公共スポーツ施設</h3><p>区市町村の体育館・プールは個人利用枠や予約制度が設けられている場合があります。自治体の施設予約サイトで料金と利用条件を確認できます。</p></div></div>
<div class="local-item"><span>04</span><div><h3>郵便物の転送</h3><p>日本郵便の転居届を提出すると、旧住所宛ての郵便物を届出日から１年間無料で転送するサービスを利用できます。</p></div></div>
<div class="nd-source"><h3>参考・公式情報</h3><c:if test="${not empty localData['cat4.link0.url']}"><a href="<c:out value="${localData['cat4.link0.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat4.link0.label']}"/></a></c:if><a href="https://www.post.japanpost.jp/" target="_blank" rel="noopener noreferrer">日本郵便 ↗</a><c:if test="${not empty localData['cat4.link2.url']}"><a href="<c:out value="${localData['cat4.link2.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat4.link2.label']}"/></a></c:if><small>情報確認日：未確認</small></div></div>
<div class="local-panel local-tone-5" role="tabpanel" id="local-panel-5" aria-labelledby="local-tab-5" tabindex="0" hidden><div class="local-panel-head"><small>SUPPORT</small><h2>生活支援</h2></div>
<c:if test="${not empty localData['cat5.item1.title']}"><div class="local-item"><span>01</span><div><h3><c:out value="${localData['cat5.item1.title']}"/></h3><p><c:out value="${localData['cat5.item1.body']}"/></p></div></div></c:if>
<c:if test="${not empty localData['cat5.item2.title']}"><div class="local-item"><span>02</span><div><h3><c:out value="${localData['cat5.item2.title']}"/></h3><p><c:out value="${localData['cat5.item2.body']}"/></p></div></div></c:if>
<div class="local-item"><span>03</span><div><h3>法律相談</h3><p>法テラスでは法的トラブルに関する情報提供を行い、条件を満たす方には無料法律相談などの制度があります。</p></div></div>
<div class="local-item"><span>04</span><div><h3>子育て支援</h3><p>保育施設、子どもの医療費助成、一時預かりなどは住所地の自治体の子育て窓口で確認できます。</p></div></div>
<c:if test="${not empty localData['cat5.item5.title']}"><div class="local-item"><span>05</span><div><h3><c:out value="${localData['cat5.item5.title']}"/></h3><p><c:out value="${localData['cat5.item5.body']}"/></p></div></div></c:if>
<div class="nd-source"><h3>参考・公式情報</h3><c:if test="${not empty localData['cat5.link0.url']}"><a href="<c:out value="${localData['cat5.link0.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat5.link0.label']}"/></a></c:if><c:if test="${not empty localData['cat5.link1.url']}"><a href="<c:out value="${localData['cat5.link1.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat5.link1.label']}"/></a></c:if><a href="https://www.houterasu.or.jp/" target="_blank" rel="noopener noreferrer">法テラス ↗</a><c:if test="${not empty localData['cat5.link3.url']}"><a href="<c:out value="${localData['cat5.link3.url']}"/>" target="_blank" rel="noopener noreferrer"><c:out value="${localData['cat5.link3.label']}"/></a></c:if><small>情報確認日：未確認</small></div></div>
</div>
<script>
(function () {
    const root = document.getElementById('local-guide');
    const tabs = Array.from(root.querySelectorAll('[role="tab"]'));
    const panels = Array.from(root.querySelectorAll('[role="tabpanel"]'));
    function activate(index, focus) {
        tabs.forEach(function (tab, i) {
            tab.setAttribute('aria-selected', String(i === index));
            tab.tabIndex = i === index ? 0 : -1;
            panels[i].hidden = i !== index;
        });
        if (focus) tabs[index].focus();
    }
    tabs.forEach(function (tab, i) {
        tab.addEventListener('click', function () { activate(i, false); });
        tab.addEventListener('keydown', function (e) {
            let next = i;
            if (e.key === 'ArrowRight') next = (i + 1) % tabs.length;
            else if (e.key === 'ArrowLeft') next = (i + tabs.length - 1) % tabs.length;
            else if (e.key === 'Home') next = 0;
            else if (e.key === 'End') next = tabs.length - 1;
            else return;
            e.preventDefault(); activate(next, true);
        });
    });
})();
</script>
