package command.region;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;

public class RegionDetailCommand implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        String region =
                (String) request.getAttribute("regionCode");

        String category =
                request.getParameter("category");


        if (region == null || category == null) {
            return;
        }


        String title;
        String english;
        String description;


        switch (category) {

            case "rent":

                title = "家賃相場";

                english = "HOUSING GUIDE";

                description =
                    "住まい探しから契約、入居に必要な費用まで。"
                    + "安心して新生活を始めるために。";

                break;


            case "cost":

                title = "平均生活費";

                english = "LIVING COST";

                description =
                    "一人暮らしに必要な毎月の支出と"
                    + "地域の物価を確認しましょう。";

                break;


            case "traffic":

                title = "交通アクセス";

                english = "DAILY TRANSPORT";

                description =
                    "通勤・通学に便利な交通機関や"
                    + "ICカード、定期券を確認しましょう。";

                break;


            default:
                return;
        }


        request.setAttribute("detailCategory", category);

        request.setAttribute("detailTitle", title);

        request.setAttribute("detailEnglish", english);

        request.setAttribute(
            "detailDescription",
            description
        );


        // 지도
        request.setAttribute(
            "mapViewBox",
            RegionDetailData.getMapViewBox(region)
        );


        // 도도부현별 통계
        Map<String, String[]> allData =
                RegionDetailData.getPrefectureData();


        List<?> prefectures =
                (List<?>) request.getAttribute(
                    "prefectureList"
                );


        List<String[]> detailList =
                new ArrayList<>();


        if (prefectures != null) {

            for (Object item : prefectures) {

                String name = item.toString();

                String[] data = allData.get(name);

                if (data != null) {

                    detailList.add(
                        new String[]{

                            name,
                            data[0],
                            data[1],
                            data[2],
                            data[3],
                            data[4]
                        }
                    );
                }
            }
        }


        request.setAttribute(
            "detailList",
            detailList
        );


        // 전국 평균 임대료
        request.setAttribute(
            "nationalRent",
            59656
        );


        // 1인 가구 생활비
        request.setAttribute(
            "livingCost",
            RegionDetailData.getLivingCost()
        );

        request.setAttribute(
            "singleCost",
            173042
        );

        request.setAttribute(
            "youngCost",
            177542
        );


        // 지역별 주거 확인사항
        request.setAttribute(
            "housingTips",
            RegionDetailData.getHousingTips(region)
        );


        // 지역별 교통카드 정보
        request.setAttribute(
            "trafficData",
            RegionDetailData.getTrafficData(region)
        );


        // 통계 및 안내 확인일
        request.setAttribute(
            "checkedDate",
            "2026年12月23日"
        );
    }
}