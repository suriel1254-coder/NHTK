package command.guide;

import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;

public class GuideDetailCommand implements CommonExecute {

    // =====================================
    // 상세 가이드 메뉴
    // =====================================

    private static final Set<String> TOPICS =
            new HashSet<String>(Arrays.asList(

                "home",
                "phone",
                "bank",
                "insurance",
                "move",
                "residence",
                "number",
                "office",
                "check",
                "local"

            ));


    // =====================================
    // 일본 47개 도도부현
    // =====================================

    private static final Set<String> REGIONS =
            new HashSet<String>(Arrays.asList(

                // 홋카이도
                "hokkaido",

                // 도호쿠
                "aomori",
                "iwate",
                "miyagi",
                "akita",
                "yamagata",
                "fukushima",

                // 관동
                "ibaraki",
                "tochigi",
                "gunma",
                "saitama",
                "chiba",
                "tokyo",
                "kanagawa",

                // 중부
                "niigata",
                "toyama",
                "ishikawa",
                "fukui",
                "yamanashi",
                "nagano",

                // 도카이
                "gifu",
                "shizuoka",
                "aichi",
                "mie",

                // 긴키
                "shiga",
                "kyoto",
                "osaka",
                "hyogo",
                "nara",
                "wakayama",

                // 주고쿠
                "tottori",
                "shimane",
                "okayama",
                "hiroshima",
                "yamaguchi",

                // 시코쿠
                "tokushima",
                "kagawa",
                "ehime",
                "kochi",

                // 규슈
                "fukuoka",
                "saga",
                "nagasaki",
                "kumamoto",
                "oita",
                "miyazaki",
                "kagoshima",

                // 오키나와
                "okinawa"

            ));


    @Override
    public void execute(HttpServletRequest request) {

        // 선택한 지역
        String region = request.getParameter("region");

        // 선택한 상세 메뉴
        String topic = request.getParameter("topic");

        // 지역 검증
        if (!REGIONS.contains(region)) {
            return;
        }

        // 메뉴 검증
        if (!TOPICS.contains(topic)) {
            return;
        }

        // 선택한 지역과 메뉴 저장
        request.setAttribute("regionKey", region);

        request.setAttribute("selectedTopic", topic);

        // 상세 페이지 지정
        request.setAttribute(
            "view",
            "/guide_detail.jsp"
        );
    }
}