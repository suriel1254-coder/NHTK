var regions = {};
var regionColors = {
    "北海道": "#8bbbd8",
    "東北": "#65a9d8",
    "関東": "#a58ac7",
    "中部": "#83b49b",
    "東海": "#d5b65d",
    "近畿": "#e58b42",
    "中国": "#c78ca9",
    "四国": "#8ab8a4",
    "九州": "#d98989",
    "沖縄": "#65bfc1"
};

var costIcons = {
    1: '<path d="M3 10L12 3L21 10V21H3Z"/><path d="M9 21V14H15V21"/>',
    2: '<path d="M3 9H21L19 21H5Z"/><path d="M7 9L10 3M17 9L14 3M9 13V17M15 13V17"/>',
    3: '<path d="M13 2L4 14H11L10 22L20 10H13Z"/>',
    4: '<path d="M4 3V9A3 3 0 0 0 10 9V3M7 3V21M17 3V21M17 3C21 6 21 10 17 13"/>',
    5: '<rect x="5" y="3" width="14" height="16" rx="3"/><path d="M5 11H19M8 19L5 22M16 19L19 22"/><circle cx="8.5" cy="15" r="1"/><circle cx="15.5" cy="15" r="1"/>',
    6: '<rect x="6" y="2" width="12" height="20" rx="2"/><path d="M10 5H14M10 19H14"/>',
    7: '<path d="M4 7H20L21 21H3Z"/><path d="M8 8V6A4 4 0 0 1 16 6V8"/>',
    8: '<rect x="3" y="3" width="18" height="18" rx="4"/><path d="M12 7V17M7 12H17"/>',
    9: '<path d="M8 3L3 6L5 11L8 9V21H16V9L19 11L21 6L16 3C14 6 10 6 8 3Z"/>',
    10: '<path d="M12 5C9 3 5 3 2 5V20C5 18 9 18 12 20C15 18 19 18 22 20V5C19 3 15 3 12 5Z"/><path d="M12 5V20"/>',
    rice: '<path d="M5 21L19 3M10 15C5 15 4 11 4 8C9 8 12 11 10 15ZM14 10C10 10 9 6 10 3C14 4 16 7 14 10ZM10 15C15 17 19 14 20 10C15 10 12 11 10 15Z"/>',
    gas: '<path d="M12 2C13 8 20 10 20 16A8 8 0 0 1 4 16C4 11 8 8 9 6C9 10 12 11 12 11C14 8 12 5 12 2Z"/><path d="M12 13C10 16 9 17 9 19A3 3 0 0 0 15 19C15 17 13 15 12 13Z"/>',
    calculator: '<rect x="5" y="2" width="14" height="20" rx="2"/><rect x="8" y="5" width="8" height="4" rx="1"/><path d="M8 12H9M15 12H16M8 15H9M15 15H16M8 18H9M15 18H16"/>'
};

var regionSelect = document.getElementById("region");
var areaSelect = document.getElementById("area");
var costTitle = document.getElementById("cost-title");
var costPage = document.getElementById("cost");
var categoryButtons = document.querySelectorAll(".cost-category-button");
var periodButtons = document.querySelectorAll(".cost-period button");
var navLinks = document.querySelectorAll(".cost-side-nav a");
var selectedCategory = 0;
var selectedRegionId = 0;
var selectedPeriod = 6;
var priceData = [];
var historyData = [];
var requestNumber = 0;
var currentRequest = null;
var loading = false;
var loadError = false;

// 1. SVG 아이콘 생성
function getIcon(name) {
    var path = costIcons[name] || costIcons[1];
    return '<svg viewBox="0 0 24 24" aria-hidden="true">' + path + '</svg>';
}

// 2. 아이콘 적용
function setIcons() {
    var summaryIcons = document.querySelectorAll(".cost-card-icon");
    var summaryNames = [1, "rice", 3, "gas"];
    for (var i = 0; i < summaryIcons.length; i++) {
        summaryIcons[i].innerHTML = getIcon(summaryNames[i]);
    }
    for (var i = 0; i < categoryButtons.length; i++) {
        var categoryId = categoryButtons[i].getAttribute("data-category");
        var icon = categoryButtons[i].querySelector(".cost-category-icon");
        icon.innerHTML = getIcon(categoryId);
    }
}

// 3. Oracle 지역 데이터 읽기
function loadRegions() {
    var data = document.querySelectorAll("#cost-region-data span");
    for (var i = 0; i < data.length; i++) {
        var region = data[i].getAttribute("data-region");
        var area = data[i].getAttribute("data-area");
        var id = data[i].getAttribute("data-id");
        if (!regions[region]) {
            regions[region] = [];
        }
        regions[region].push({
            id: id,
            name: area
        });
    }
}

// 4. 지방 목록 생성
function setRegions() {
    regionSelect.innerHTML = "";
    for (var region in regions) {
        if (Object.prototype.hasOwnProperty.call(regions, region)) {
            var option = document.createElement("option");
            option.value = region;
            option.textContent = region;
            regionSelect.appendChild(option);
        }
    }
    if (regionSelect.options.length === 0) {
        regionSelect.disabled = true;
        areaSelect.disabled = true;
        document.getElementById("cost-region-message").hidden = false;
        return;
    }
    var selectedRegion = regionSelect.getAttribute("data-selected");
    if (regions[selectedRegion]) {
        regionSelect.value = selectedRegion;
    }
    setAreas(areaSelect.getAttribute("data-selected"));
}

// 5. 도도부현 목록 생성
function setAreas(selectedArea) {
    var region = regionSelect.value;
    var areas = regions[region] || [];
    areaSelect.innerHTML = "";
    for (var i = 0; i < areas.length; i++) {
        var option = document.createElement("option");
        option.value = areas[i].name;
        option.textContent = areas[i].name;
        option.setAttribute("data-id", areas[i].id);
        areaSelect.appendChild(option);
    }
    for (var i = 0; i < areaSelect.options.length; i++) {
        if (areaSelect.options[i].value === selectedArea) {
            areaSelect.selectedIndex = i;
            break;
        }
    }
    changeArea();
}

// 6. 지역명 및 색상 변경
function changeArea() {
    var region = regionSelect.value;
    var area = areaSelect.value;
    if (areaSelect.selectedIndex < 0) {
        return;
    }
    var option = areaSelect.options[areaSelect.selectedIndex];
    selectedRegionId = Number(option.getAttribute("data-id"));
    costTitle.textContent = area + "の生活物価";
    costPage.style.setProperty("--cost-color", regionColors[region] || "#65a9d8");
    resetPriceData();
    loadPrices();
}

// 7. 지역 변경 시 이전 가격 초기화
function resetPriceData() {
    priceData = [];
    historyData = [];
    var summaryIds = ["rent-price", "rice-price", "electric-price", "gas-price"];
    var unitIds = ["rent-unit", "rice-unit", "electric-unit", "gas-unit"];
    for (var i = 0; i < summaryIds.length; i++) {
        document.getElementById(summaryIds[i]).innerHTML = "— <small>円</small>";
        document.getElementById(unitIds[i]).textContent = "データ未取得";
    }
    document.getElementById("cost-summary-month").textContent = "最新の調査データ";
    document.getElementById("cost-month").innerHTML = '<option value="">データ未取得</option>';
    document.getElementById("cost-item").innerHTML = '<option value="">品目を選択</option>';
    renderPriceTable();
    renderHistory();
}

// 8. 전월 계산
function previousMonth(month) {
    var parts = month.split("-");
    var year = Number(parts[0]);
    var m = Number(parts[1]) - 1;
    if (m === 0) {
        year--;
        m = 12;
    }
    return year + "-" + (m < 10 ? "0" : "") + m;
}

// 9. Oracle 가격 데이터 조회
function loadPrices() {
    var token = ++requestNumber;
    if (currentRequest) {
        currentRequest.abort();
    }
    loading = true;
    loadError = false;
    var message = document.getElementById("cost-region-message");
    message.hidden = true;
    renderPriceTable();
    var xhr = new XMLHttpRequest();
    currentRequest = xhr;
    var url = costPage.getAttribute("data-url");
    xhr.open("GET", url + "?t_gubun=data&regionId=" + selectedRegionId, true);
    xhr.timeout = 30000;
    xhr.onload = function() {
        if (token !== requestNumber) {
            return;
        }
        if (xhr.status !== 200) {
            failed();
            return;
        }
        try {
            var result = JSON.parse(xhr.responseText);
            if (!Array.isArray(result)) {
                throw new Error("Invalid response");
            }
            priceData = result;
            var lookup = {};
            for (var i = 0; i < priceData.length; i++) {
                var row = priceData[i];
                lookup[row.itemId + ":" + row.month] = row.price;
            }
            for (var i = 0; i < priceData.length; i++) {
                var row = priceData[i];
                var prev = lookup[row.itemId + ":" + previousMonth(row.month)];
                if (prev !== undefined && prev !== null && Number(prev) !== 0) {
                    row.change = (Number(row.price) - Number(prev)) / Number(prev) * 100;
                } else {
                    row.change = null;
                }
            }
            loading = false;
            currentRequest = null;
            setMonthOptions();
            renderSummary();
            renderPriceTable();
            setItemOptions();
        } catch (e) {
            console.error(e);
            failed();
        }
    };
    function failed() {
        if (token !== requestNumber) {
            return;
        }
        loading = false;
        loadError = true;
        currentRequest = null;
        resetPriceData();
        message.textContent = "物価データを取得できませんでした。";
        message.hidden = false;
        renderPriceTable();
    }
    xhr.onerror = failed;
    xhr.ontimeout = failed;
    xhr.send();
}

// 10. 조사 연월 목록 생성
function setMonthOptions() {
    var select = document.getElementById("cost-month");
    var months = {};
    select.innerHTML = "";
    for (var i = 0; i < priceData.length; i++) {
        months[priceData[i].month] = true;
    }
    var monthList = Object.keys(months).sort().reverse();
    for (var i = 0; i < monthList.length; i++) {
        var month = monthList[i];
        var option = document.createElement("option");
        option.value = month;
        option.textContent = formatMonth(month);
        select.appendChild(option);
    }
    if (monthList.length === 0) {
        select.innerHTML = '<option value="">データ未取得</option>';
    }
}

// 11. 연월 표시
function formatMonth(month) {
    if (!month) {
        return "—";
    }
    var parts = month.split("-");
    return parts[0] + "年" + Number(parts[1]) + "月";
}

// 12. 가격 형식 변경
function formatPrice(price) {
    if (price === null || price === undefined || price === "") {
        return "—";
    }
    var value = Number(price);
    if (!isFinite(value)) {
        return "—";
    }
    return value.toLocaleString("ja-JP", {
        maximumFractionDigits: 2
    });
}

// 13. 전월 대비 표시
function formatChange(change) {
    if (change === null || change === undefined || change === "") {
        return "—";
    }
    var value = Number(change);
    if (!isFinite(value)) {
        return "—";
    }
    return (value > 0 ? "+" : "") + value.toFixed(1) + "%";
}

// 14. 상단 카드 가격 표시
function setCard(priceId, unitId, data) {
    var priceElement = document.getElementById(priceId);
    var unitElement = document.getElementById(unitId);
    priceElement.textContent = data ? formatPrice(data.price) : "—";
    var small = document.createElement("small");
    small.textContent = " 円";
    priceElement.appendChild(small);
    unitElement.textContent = data ? data.itemName + " / " + data.unit : "データなし";
}

// 15. 상단 카드에 사용할 품목 조회
function findSummaryItem(month, categoryId, pattern, preferredCode) {
    var fallback = null;
    for (var i = 0; i < priceData.length; i++) {
        var row = priceData[i];
        if (row.month !== month || Number(row.categoryId) !== categoryId) {
            continue;
        }
        if (!pattern.test(row.itemName)) {
            continue;
        }
        if (preferredCode && row.code === preferredCode) {
            return row;
        }
        if (fallback === null) {
            fallback = row;
        }
    }
    return fallback;
}

// 16. 생활물가 요약 출력
function renderSummary() {
    var month = document.getElementById("cost-month").value;
    var rent = findSummaryItem(month, 1, /家賃/, "03001");
    var rice = findSummaryItem(month, 2, /うるち米/, "01001");
    var electric = findSummaryItem(month, 3, /電気代|電気料金|電気料/, null);
    var gas = findSummaryItem(month, 3, /都市ガス/, null);
    setCard("rent-price", "rent-unit", rent);
    setCard("rice-price", "rice-unit", rice);
    setCard("electric-price", "electric-unit", electric);
    setCard("gas-price", "gas-unit", gas);
    document.getElementById("cost-summary-month").textContent = month ? formatMonth(month) + "の調査データ" : "データ未取得";
}

// 17. 카테고리 선택
function selectCategory(button) {
    var categoryId = Number(button.getAttribute("data-category"));
    var isSelected = selectedCategory === categoryId;
    for (var i = 0; i < categoryButtons.length; i++) {
        categoryButtons[i].classList.remove("active");
        categoryButtons[i].setAttribute("aria-pressed", "false");
    }
    if (isSelected) {
        selectedCategory = 0;
        document.getElementById("cost-category-label").textContent = "すべてのカテゴリー";
    } else {
        selectedCategory = categoryId;
        button.classList.add("active");
        button.setAttribute("aria-pressed", "true");
        document.getElementById("cost-category-label").textContent = button.querySelector(".cost-category-name").textContent;
    }
    renderPriceTable();
    setItemOptions();
}

// 18. 테이블 셀 생성
function addCell(row, value, className) {
    var cell = document.createElement("td");
    cell.textContent = value;
    if (className) {
        cell.className = className;
    }
    row.appendChild(cell);
}

// 19. 빈 테이블 표시
function setEmptyTable(body, colspan, message) {
    body.innerHTML = "";
    var row = document.createElement("tr");
    var cell = document.createElement("td");
    row.className = "cost-empty-row";
    cell.colSpan = colspan;
    cell.textContent = message;
    row.appendChild(cell);
    body.appendChild(row);
}

// 20. 물가 테이블 출력
function renderPriceTable() {
    var body = document.getElementById("cost-price-body");
    var search = document.getElementById("cost-search").value.toLowerCase().trim();
    var month = document.getElementById("cost-month").value;
    var count = 0;
    body.innerHTML = "";
    if (loading || loadError) {
        setEmptyTable(body, 4, loading ? "読み込み中..." : "物価データを取得できませんでした。");
        document.getElementById("cost-result-count").textContent = "0件の品目";
        return;
    }
    for (var i = 0; i < priceData.length; i++) {
        var data = priceData[i];
        if (Number(data.regionId) !== selectedRegionId) {
            continue;
        }
        if (selectedCategory !== 0 && Number(data.categoryId) !== selectedCategory) {
            continue;
        }
        if (month && data.month !== month) {
            continue;
        }
        if (String(data.itemName).toLowerCase().indexOf(search) === -1) {
            continue;
        }
        var row = document.createElement("tr");
        row.setAttribute("data-item", data.itemId);
        row.style.cursor = "pointer";
        row.tabIndex = 0;
        addCell(row, data.itemName);
        addCell(row, data.unit);
        addCell(row, data.price === null ? "—" : formatPrice(data.price) + " 円");
        addCell(row, formatChange(data.change), data.change > 0 ? "cost-up" : data.change < 0 ? "cost-down" : "");
        body.appendChild(row);
        count++;
    }
    if (count === 0) {
        var message = priceData.length === 0 ? "現在、物価データは登録されていません。" : "該当する品目がありません。";
        setEmptyTable(body, 4, message);
    }
    document.getElementById("cost-result-count").textContent = count + "件の品目";
}

// 21. 그래프 품목 목록 생성
function setItemOptions() {
    var select = document.getElementById("cost-item");
    var oldValue = select.value;
    var items = {};
    select.innerHTML = "";
    for (var i = 0; i < priceData.length; i++) {
        var row = priceData[i];
        if (selectedCategory !== 0 && Number(row.categoryId) !== selectedCategory) {
            continue;
        }
        if (items[row.itemId]) {
            continue;
        }
        items[row.itemId] = row;
        var option = document.createElement("option");
        option.value = row.itemId;
        option.textContent = row.itemName;
        select.appendChild(option);
    }
    if (select.options.length === 0) {
        select.innerHTML = '<option value="">品目を選択</option>';
    } else if (items[oldValue]) {
        select.value = oldValue;
    } else {
        for (var i = 0; i < select.options.length; i++) {
            var item = items[select.options[i].value];
            if (item && item.code === "01001") {
                select.selectedIndex = i;
                break;
            }
        }
    }
    updateHistory();
}

// 22. 품목별 가격 추이 생성
function updateHistory() {
    var itemId = document.getElementById("cost-item").value;
    var values = {};
    var months = {};
    historyData = [];
    if (!itemId) {
        renderHistory();
        return;
    }
    for (var i = 0; i < priceData.length; i++) {
        var row = priceData[i];
        months[row.month] = true;
        if (String(row.itemId) === String(itemId)) {
            values[row.month] = row;
        }
    }
    var monthList = Object.keys(months).sort();
    if (monthList.length > 0) {
        var first = monthList[0];
        var month = monthList[monthList.length - 1];
        while (month >= first) {
            historyData.unshift(values[month] || {
                month: month,
                price: null,
                change: null
            });
            month = previousMonth(month);
        }
    }
    renderHistory();
}

// 23. 그래프 기간 선택
function selectPeriod(button) {
    selectedPeriod = Number(button.getAttribute("data-period"));
    for (var i = 0; i < periodButtons.length; i++) {
        periodButtons[i].classList.remove("active");
    }
    button.classList.add("active");
    renderHistory();
}

// 24. SVG 요소 생성
function createSvgElement(name, attributes) {
    var element = document.createElementNS("http://www.w3.org/2000/svg", name);
    for (var key in attributes) {
        element.setAttribute(key, attributes[key]);
    }
    return element;
}

// 25. 월별 가격 추이 출력
function renderHistory() {
    var chart = document.getElementById("cost-chart-data");
    var empty = document.getElementById("cost-chart-empty");
    var body = document.getElementById("cost-history-body");
    var data = historyData.slice().sort(function(a, b) {
        return String(a.month).localeCompare(String(b.month));
    }).slice(-selectedPeriod);
    chart.innerHTML = "";
    body.innerHTML = "";
    var prices = [];
    for (var i = 0; i < data.length; i++) {
        if (data[i].price !== null && data[i].price !== undefined && data[i].price !== "" && isFinite(Number(data[i].price))) {
            prices.push(Number(data[i].price));
        }
    }
    if (prices.length === 0) {
        empty.style.display = "";
        document.getElementById("cost-average").innerHTML = "— <small>円</small>";
        document.getElementById("cost-maximum").innerHTML = "— <small>円</small>";
        document.getElementById("cost-minimum").innerHTML = "— <small>円</small>";
        setEmptyTable(body, 3, "表示するデータがありません。");
        return;
    }
    empty.style.display = "none";
    var maximum = Math.max.apply(null, prices);
    var minimum = Math.min.apply(null, prices);
    var total = 0;
    for (var i = 0; i < prices.length; i++) {
        total += prices[i];
    }
    var average = total / prices.length;
    var upper = maximum + Math.max((maximum - minimum) * 0.1, 1);
    var lower = Math.max(0, minimum - Math.max((maximum - minimum) * 0.1, 1));
    var range = upper - lower;
    var points = [];
    for (var i = 0; i <= 4; i++) {
        var axisLabel = createSvgElement("text", {
            x: 48,
            y: 24 + i * 50,
            "text-anchor": "end",
            "class": "cost-chart-label"
        });
        axisLabel.textContent = formatPrice(upper - range * i / 4);
        chart.appendChild(axisLabel);
    }
    for (var i = 0; i < data.length; i++) {
        var price = Number(data[i].price);
        var x = data.length === 1 ? 520 : 60 + 920 * i / (data.length - 1);
        var label = createSvgElement("text", {
            x: x,
            y: 250,
            "text-anchor": "middle",
            "class": "cost-chart-label"
        });
        label.textContent = data[i].month;
        chart.appendChild(label);
        if (data[i].price === null || data[i].price === undefined || data[i].price === "" || !isFinite(price)) {
            points.push(null);
        } else {
            var y = 220 - (price - lower) / range * 200;
            points.push({
                x: x,
                y: y,
                price: price,
                month: data[i].month
            });
        }
        var row = document.createElement("tr");
        addCell(row, formatMonth(data[i].month));
        addCell(row, data[i].price === null ? "—" : formatPrice(data[i].price) + " 円");
        addCell(row, formatChange(data[i].change), data[i].change > 0 ? "cost-up" : data[i].change < 0 ? "cost-down" : "");
        body.appendChild(row);
    }
    var path = "";
    var connected = false;
    for (var i = 0; i < points.length; i++) {
        if (!points[i]) {
            connected = false;
            continue;
        }
        path += (connected ? " L " : " M ") + points[i].x + " " + points[i].y;
        connected = true;
    }
    chart.appendChild(createSvgElement("path", {
        d: path,
        "class": "cost-chart-line"
    }));
    for (var i = 0; i < points.length; i++) {
        if (!points[i]) {
            continue;
        }
        var circle = createSvgElement("circle", {
            cx: points[i].x,
            cy: points[i].y,
            r: 5,
            "class": "cost-chart-point"
        });
        var tooltip = createSvgElement("title", {});
        tooltip.textContent = formatMonth(points[i].month) + " : " + formatPrice(points[i].price) + "円";
        circle.appendChild(tooltip);
        chart.appendChild(circle);
    }
    document.getElementById("cost-average").textContent = formatPrice(average) + " 円";
    document.getElementById("cost-maximum").textContent = formatPrice(maximum) + " 円";
    document.getElementById("cost-minimum").textContent = formatPrice(minimum) + " 円";
}

// 26. 우측 NAV 설정
function setNavigation() {
    for (var i = 0; i < navLinks.length; i++) {
        navLinks[i].addEventListener("click", function(event) {
            event.preventDefault();
            var target = document.querySelector(this.getAttribute("href"));
            if (target) {
                target.scrollIntoView({
                    behavior: "smooth",
                    block: "start"
                });
            }
        });
    }
    window.addEventListener("scroll", function() {
        var activeIndex = 0;
        for (var i = 0; i < navLinks.length; i++) {
            var section = document.querySelector(navLinks[i].getAttribute("href"));
            if (section && section.getBoundingClientRect().top <= 180) {
                activeIndex = i;
            }
        }
        for (var i = 0; i < navLinks.length; i++) {
            navLinks[i].classList.toggle("active", i === activeIndex);
        }
    });
}

// 27. 이벤트 설정
function setEvents() {
    regionSelect.addEventListener("change", function() {
        setAreas();
    });
    areaSelect.addEventListener("change", changeArea);
    document.getElementById("cost-search").addEventListener("input", renderPriceTable);
    document.getElementById("cost-month").addEventListener("change", function() {
        renderSummary();
        renderPriceTable();
    });
    document.getElementById("cost-item").addEventListener("change", updateHistory);
    document.getElementById("cost-price-body").addEventListener("click", function(event) {
        var row = event.target.closest("tr[data-item]");
        if (row) {
            document.getElementById("cost-item").value = row.getAttribute("data-item");
            updateHistory();
        }
    });
    document.getElementById("cost-price-body").addEventListener("keydown", function(event) {
        if (event.key === "Enter" || event.key === " ") {
            var row = event.target.closest("tr[data-item]");
            if (row) {
                event.preventDefault();
                document.getElementById("cost-item").value = row.getAttribute("data-item");
                updateHistory();
            }
        }
    });
    for (var i = 0; i < categoryButtons.length; i++) {
        categoryButtons[i].addEventListener("click", function() {
            selectCategory(this);
        });
    }
    for (var i = 0; i < periodButtons.length; i++) {
        periodButtons[i].addEventListener("click", function() {
            selectPeriod(this);
        });
    }
}

// 28. 초기 실행
function init() {
    loadRegions();
    setIcons();
    setEvents();
    setNavigation();
    setRegions();
}

init();