package command.guide;

import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;

public class GuideCommand implements CommonExecute {

    private static final Map<String, String> REGION_MAP =
            new HashMap<String, String>();

    static {

        // =====================================
        // 1. 홋카이도
        // =====================================

        REGION_MAP.put("北海道", "hokkaido");

        // =====================================
        // 2. 도호쿠
        // =====================================

        REGION_MAP.put("青森県", "aomori");
        REGION_MAP.put("岩手県", "iwate");
        REGION_MAP.put("宮城県", "miyagi");
        REGION_MAP.put("秋田県", "akita");
        REGION_MAP.put("山形県", "yamagata");
        REGION_MAP.put("福島県", "fukushima");

        // =====================================
        // 3. 관동
        // =====================================

        REGION_MAP.put("茨城県", "ibaraki");
        REGION_MAP.put("栃木県", "tochigi");
        REGION_MAP.put("群馬県", "gunma");
        REGION_MAP.put("埼玉県", "saitama");
        REGION_MAP.put("千葉県", "chiba");
        REGION_MAP.put("東京都", "tokyo");
        REGION_MAP.put("神奈川県", "kanagawa");

        // =====================================
        // 4. 중부
        // =====================================

        REGION_MAP.put("新潟県", "niigata");
        REGION_MAP.put("富山県", "toyama");
        REGION_MAP.put("石川県", "ishikawa");
        REGION_MAP.put("福井県", "fukui");
        REGION_MAP.put("山梨県", "yamanashi");
        REGION_MAP.put("長野県", "nagano");

        // =====================================
        // 5. 도카이
        // =====================================

        REGION_MAP.put("岐阜県", "gifu");
        REGION_MAP.put("静岡県", "shizuoka");
        REGION_MAP.put("愛知県", "aichi");
        REGION_MAP.put("三重県", "mie");

        // =====================================
        // 6. 긴키
        // =====================================

        REGION_MAP.put("滋賀県", "shiga");
        REGION_MAP.put("京都府", "kyoto");
        REGION_MAP.put("大阪府", "osaka");
        REGION_MAP.put("兵庫県", "hyogo");
        REGION_MAP.put("奈良県", "nara");
        REGION_MAP.put("和歌山県", "wakayama");

        // =====================================
        // 7. 주고쿠
        // =====================================

        REGION_MAP.put("鳥取県", "tottori");
        REGION_MAP.put("島根県", "shimane");
        REGION_MAP.put("岡山県", "okayama");
        REGION_MAP.put("広島県", "hiroshima");
        REGION_MAP.put("山口県", "yamaguchi");

        // =====================================
        // 8. 시코쿠
        // =====================================

        REGION_MAP.put("徳島県", "tokushima");
        REGION_MAP.put("香川県", "kagawa");
        REGION_MAP.put("愛媛県", "ehime");
        REGION_MAP.put("高知県", "kochi");

        // =====================================
        // 9. 규슈
        // =====================================

        REGION_MAP.put("福岡県", "fukuoka");
        REGION_MAP.put("佐賀県", "saga");
        REGION_MAP.put("長崎県", "nagasaki");
        REGION_MAP.put("熊本県", "kumamoto");
        REGION_MAP.put("大分県", "oita");
        REGION_MAP.put("宮崎県", "miyazaki");
        REGION_MAP.put("鹿児島県", "kagoshima");

        // =====================================
        // 10. 오키나와
        // =====================================

        REGION_MAP.put("沖縄県", "okinawa");
    }

    @Override
    public void execute(HttpServletRequest request) {

        // 선택한 도도부현 이름
        String prefecture =
                request.getParameter("prefecture");

        if (prefecture == null) {
            return;
        }

        prefecture = prefecture.trim();

        // 일본어 지역명을 영문 코드로 변환
        String regionKey = REGION_MAP.get(prefecture);

        // 등록되지 않은 지역 처리
        if (regionKey == null) {
            return;
        }

        // Servlet에 전달
        request.setAttribute("regionKey", regionKey);

        request.setAttribute(
            "selectedPrefecture",
            prefecture
        );
    }
}