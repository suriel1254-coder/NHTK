package common;

import java.math.BigDecimal;
import java.sql.Date;
import java.time.YearMonth;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;
import dao.CostDao;
import dto.CostRegionDto;
import dto.CostPriceDto;

public class CostDataSync {
    private final CostApi api = new CostApi();
    private final CostDao dao = CostDao.getDao();

    public void sync() throws Exception {
        long startTime = System.currentTimeMillis();
        JSONObject meta = api.getMetaInfo();
        JSONObject metadata = meta.getJSONObject("METADATA_INF");
        JSONArray classes = metadata.getJSONObject("CLASS_INF").getJSONArray("CLASS_OBJ");
        Map<String, String> itemNames = new HashMap<>();
        Map<String, String> areaNames = new HashMap<>();
        ArrayList<String> timeCodes = new ArrayList<>();
        Map<String, Long> itemIds = new LinkedHashMap<>();

        // API 메타데이터 분석
        for (int i = 0; i < classes.length(); i++) {
            JSONObject obj = classes.getJSONObject(i);
            String id = obj.getString("@id");
            JSONArray values = toArray(obj.get("CLASS"));
            for (int j = 0; j < values.length(); j++) {
                JSONObject value = values.getJSONObject(j);
                String code = value.getString("@code");
                String name = value.getString("@name");
                if ("cat02".equals(id)) {
                    itemNames.put(code, name);
                } else if ("area".equals(id)) {
                    areaNames.put(code, name);
                } else if ("time".equals(id)) {
                    if (code.matches("\\d{10}")) {
                        int month = Integer.parseInt(code.substring(6, 8));
                        if (month >= 1 && month <= 12 && !timeCodes.contains(code)) {
                            timeCodes.add(code);
                        }
                    }
                }
            }
        }

        Collections.sort(timeCodes, Collections.reverseOrder());
        if (timeCodes.isEmpty()) {
            throw new IllegalStateException("조사 연월 데이터가 없습니다.");
        }

        // 1. 住居費
        registerItem(itemNames, itemIds, "03001", 1, "調査規格参照");
        registerItem(itemNames, itemIds, "03011", 1, "調査規格参照");
        registerItem(itemNames, itemIds, "03012", 1, "調査規格参照");

        // 2. 食料品
        registerItem(itemNames, itemIds, "01001", 2, "調査規格参照");
        registerItem(itemNames, itemIds, "01002", 2, "調査規格参照");
        registerItem(itemNames, itemIds, "01021", 2, "調査規格参照");
        registerItem(itemNames, itemIds, "01031", 2, "調査規格参照");
        registerItem(itemNames, itemIds, "01042", 2, "調査規格参照");
        registerItem(itemNames, itemIds, "01211", 2, "調査規格参照");
        registerItem(itemNames, itemIds, "01214", 2, "調査規格参照");
        registerItem(itemNames, itemIds, "01303", 2, "調査規格参照");
        registerItem(itemNames, itemIds, "01341", 2, "調査規格参照");
        registerItem(itemNames, itemIds, "01401", 2, "調査規格参照");
        registerItem(itemNames, itemIds, "01581", 2, "調査規格参照");

        // 3. 水道光熱費
        registerItem(itemNames, itemIds, "03511", 3, "調査規格参照");
        registerItem(itemNames, itemIds, "03605", 3, "調査規格参照");
        registerItem(itemNames, itemIds, "03800", 3, "調査規格参照");
        registerItem(itemNames, itemIds, "04600", 3, "調査規格参照");

		// 4. 外食費
		registerItem(itemNames, itemIds, "02101", 4, "調査規格参照");
		registerItem(itemNames, itemIds, "02102", 4, "調査規格参照");
		registerItem(itemNames, itemIds, "02121", 4, "調査規格参照");
		registerItem(itemNames, itemIds, "02123", 4, "調査規格参照");
		registerItem(itemNames, itemIds, "02133", 4, "調査規格参照");
		registerItem(itemNames, itemIds, "02135", 4, "調査規格参照");
		registerItem(itemNames, itemIds, "02136", 4, "調査規格参照");
		
        // 5. 交通費
        registerItem(itemNames, itemIds, "07691", 5, "調査規格参照");
        registerItem(itemNames, itemIds, "07695", 5, "調査規格参照");
        registerItem(itemNames, itemIds, "07699", 5, "調査規格参照");
        registerItem(itemNames, itemIds, "07701", 5, "調査規格参照");
        registerItem(itemNames, itemIds, "07705", 5, "調査規格参照");

        // 6. 通信費
        registerItem(itemNames, itemIds, "07413", 6, "調査規格参照");

        // 7. 日用品
        registerItem(itemNames, itemIds, "04413", 7, "調査規格参照");
        registerItem(itemNames, itemIds, "04431", 7, "調査規格参照");
        registerItem(itemNames, itemIds, "04441", 7, "調査規格参照");
        registerItem(itemNames, itemIds, "09623", 7, "調査規格参照");

     // 8. 保健医療
        registerItem(itemNames, itemIds, "06001", 8, "調査規格参照");
        registerItem(itemNames, itemIds, "06002", 8, "調査規格参照");
        registerItem(itemNames, itemIds, "06012", 8, "調査規格参照");
        registerItem(itemNames, itemIds, "06062", 8, "調査規格参照");
        registerItem(itemNames, itemIds, "06102", 8, "調査規格参照");
        
        // 9. 被服・美容
        registerItem(itemNames, itemIds, "05202", 9, "調査規格参照");
        registerItem(itemNames, itemIds, "05234", 9, "調査規格参照");
        registerItem(itemNames, itemIds, "05711", 9, "調査規格参照");
        registerItem(itemNames, itemIds, "09511", 9, "調査規格参照");

        // 10. 教養・娯楽
        registerItem(itemNames, itemIds, "09201", 10, "調査規格参照");

        // 최근 12개월 조사 코드
        int monthCount = Math.min(12, timeCodes.size());
        ArrayList<String> selectedMonths = new ArrayList<>(timeCodes.subList(0, monthCount));
        String timeParameter = String.join(",", selectedMonths);
        String itemParameter = String.join(",", itemIds.keySet());
        ArrayList<CostRegionDto> regions = dao.getRegionList();

        if (regions.isEmpty()) {
            throw new IllegalStateException("등록된 지역이 없습니다.");
        }

        int total = 0;
        int completed = 0;
        int skipped = 0;

        System.out.println("===== 생활물가 데이터 수집 시작 =====");
        System.out.println("전체 지역 : " + regions.size() + "개");
        System.out.println("전체 품목 : " + itemIds.size() + "개");
        System.out.println("수집 기간 : " + monthCount + "개월");
        System.out.println("저장 방식 : JDBC Batch");

        // 지역별 데이터 수집
        for (CostRegionDto region : regions) {
            long regionStartTime = System.currentTimeMillis();
            String areaCode = region.getApiAreaCode();

            if (areaCode == null || !areaNames.containsKey(areaCode)) {
                System.out.println("지역 코드 확인 필요 : " + region.getPrefectureName());
                skipped++;
                continue;
            }

            int startPosition = 1;
            ArrayList<CostPriceDto> priceBatch = new ArrayList<>();

            // API 가격 데이터 조회
            while (true) {
                JSONObject response = api.getPriceData(areaCode, timeParameter, itemParameter, startPosition);
                JSONObject statistical = response.getJSONObject("STATISTICAL_DATA");
                JSONObject dataInfo = statistical.optJSONObject("DATA_INF");

                if (dataInfo == null || !dataInfo.has("VALUE")) {
                    break;
                }

                JSONArray values = toArray(dataInfo.get("VALUE"));

                // JSON 가격 데이터 분석
                for (int i = 0; i < values.length(); i++) {
                    JSONObject value = values.getJSONObject(i);
                    String itemCode = value.optString("@cat02");
                    String timeCode = value.optString("@time");
                    String priceText = value.optString("$").replace(",", "").trim();
                    Long itemId = itemIds.get(itemCode);

                    if (itemId == null || !selectedMonths.contains(timeCode)) {
                        continue;
                    }

                    if (!areaCode.equals(value.optString("@area"))) {
                        continue;
                    }

                    if (!"円".equals(value.optString("@unit"))) {
                        continue;
                    }

                    BigDecimal price;

                    try {
                        price = new BigDecimal(priceText);
                    } catch (NumberFormatException e) {
                        continue;
                    }

                    if (price.signum() < 0) {
                        continue;
                    }

                    int year = Integer.parseInt(timeCode.substring(0, 4));
                    int month = Integer.parseInt(timeCode.substring(6, 8));
                    Date surveyMonth = Date.valueOf(YearMonth.of(year, month).atDay(1));

                    CostPriceDto dto = new CostPriceDto(region.getRegionId(), itemId, surveyMonth, price, null);
                    priceBatch.add(dto);
                }

                // 다음 페이지 확인
                JSONObject resultInfo = statistical.optJSONObject("RESULT_INF");
                int nextKey = resultInfo == null ? 0 : resultInfo.optInt("NEXT_KEY", 0);

                if (nextKey <= startPosition) {
                    break;
                }

                startPosition = nextKey;
            }

            // 지역별 가격 데이터 일괄 저장
            dao.savePriceBatch(priceBatch);

            total += priceBatch.size();
            completed++;

            double progress = (double) completed / regions.size() * 100;
            double elapsed = (System.currentTimeMillis() - regionStartTime) / 1000.0;

            System.out.printf("[%d/%d] %.1f%% | %s / %s : %d건 저장 (%.2f초)%n",
                    completed,
                    regions.size(),
                    progress,
                    region.getPrefectureName(),
                    areaNames.get(areaCode),
                    priceBatch.size(),
                    elapsed);
        }

        double totalTime = (System.currentTimeMillis() - startTime) / 1000.0;

        System.out.println("===== 생활물가 데이터 수집 완료 =====");
        System.out.println("완료 지역 : " + completed + "개");
        System.out.println("제외 지역 : " + skipped + "개");
        System.out.println("전체 저장 및 갱신 : " + total + "건");
        System.out.printf("전체 소요 시간 : %.2f초%n", totalTime);
    }

    // API 품목 등록
    private void registerItem(Map<String, String> itemNames, Map<String, Long> itemIds, String code, int categoryId, String unit) throws Exception {
        String name = itemNames.get(code);

        if (name == null) {
            throw new IllegalStateException("품목 코드 확인 필요 : " + code);
        }

        name = name.replaceFirst("^\\d+\\s+", "");
        dao.saveItem(categoryId, name, unit, code);

        long itemId = dao.getItemId(code);

        if (itemId < 0) {
            throw new IllegalStateException("품목 등록 실패 : " + code);
        }

        itemIds.put(code, itemId);
    }

    // JSON 배열 변환
    private JSONArray toArray(Object value) {
        if (value instanceof JSONArray) {
            return (JSONArray) value;
        }
        return new JSONArray().put(value);
    }

    // 데이터 수집 실행
    public static void main(String[] args) {
        try {
            new CostDataSync().sync();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}