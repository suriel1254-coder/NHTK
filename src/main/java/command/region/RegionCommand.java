package command.region;

import java.util.Arrays;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;

public class RegionCommand implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        String region = request.getParameter("region");

        if (region == null) {
            return;
        }

        switch (region) {

            // 홋카이도
            case "hokkaido":

                setRegion(
                    request,
                    "hokkaido",
                    "北海道",
                    "北海道",
                    "HOKKAIDO REGION",
                    "札幌・函館・旭川・小樽・帯広・釧路",
                    "北海道"
                );

                break;


            // 도호쿠
            case "tohoku":

                setRegion(
                    request,
                    "tohoku",
                    "東北",
                    "東北地方",
                    "TOHOKU REGION",
                    "青森・岩手・宮城・秋田・山形・福島",
                    "青森県",
                    "岩手県",
                    "宮城県",
                    "秋田県",
                    "山形県",
                    "福島県"
                );

                break;


            // 관동
            case "kanto":

                setRegion(
                    request,
                    "kanto",
                    "関東",
                    "関東地方",
                    "KANTO REGION",
                    "東京・神奈川・埼玉・千葉・茨城・栃木・群馬",
                    "東京都",
                    "神奈川県",
                    "埼玉県",
                    "千葉県",
                    "茨城県",
                    "栃木県",
                    "群馬県"
                );

                break;


            // 중부
            case "chubu":

                setRegion(
                    request,
                    "chubu",
                    "中部",
                    "中部地方",
                    "CHUBU REGION",
                    "新潟・富山・石川・福井・山梨・長野",
                    "新潟県",
                    "富山県",
                    "石川県",
                    "福井県",
                    "山梨県",
                    "長野県"
                );

                break;


            // 동해
            case "tokai":

                setRegion(
                    request,
                    "tokai",
                    "東海",
                    "東海地方",
                    "TOKAI REGION",
                    "愛知・静岡・岐阜・三重",
                    "愛知県",
                    "静岡県",
                    "岐阜県",
                    "三重県"
                );

                break;


            // 긴키
            case "kansai":

                setRegion(
                    request,
                    "kansai",
                    "近畿",
                    "近畿地方",
                    "KANSAI REGION",
                    "大阪・京都・兵庫・滋賀・奈良・和歌山",
                    "大阪府",
                    "京都府",
                    "兵庫県",
                    "滋賀県",
                    "奈良県",
                    "和歌山県"
                );

                break;


            // 주고쿠
            case "chugoku":

                setRegion(
                    request,
                    "chugoku",
                    "中国",
                    "中国地方",
                    "CHUGOKU REGION",
                    "鳥取・島根・岡山・広島・山口",
                    "鳥取県",
                    "島根県",
                    "岡山県",
                    "広島県",
                    "山口県"
                );

                break;


            // 시코쿠
            case "shikoku":

                setRegion(
                    request,
                    "shikoku",
                    "四国",
                    "四国地方",
                    "SHIKOKU REGION",
                    "徳島・香川・愛媛・高知",
                    "徳島県",
                    "香川県",
                    "愛媛県",
                    "高知県"
                );

                break;


            // 규슈
            case "kyushu":

                setRegion(
                    request,
                    "kyushu",
                    "九州",
                    "九州地方",
                    "KYUSHU REGION",
                    "福岡・佐賀・長崎・熊本・大分・宮崎・鹿児島",
                    "福岡県",
                    "佐賀県",
                    "長崎県",
                    "熊本県",
                    "大分県",
                    "宮崎県",
                    "鹿児島県"
                );

                break;


            // 오키나와
            case "okinawa":

                setRegion(
                    request,
                    "okinawa",
                    "沖縄",
                    "沖縄地方",
                    "OKINAWA REGION",
                    "沖縄",
                    "沖縄県"
                );

                break;

            default:
                break;
        }
    }


    // 지역 공통 데이터 설정
    private void setRegion(
            HttpServletRequest request,
            String code,
            String name,
            String title,
            String english,
            String description,
            String... prefectures) {

        request.setAttribute("regionCode", code);

        request.setAttribute("regionName", name);

        request.setAttribute("regionTitle", title);

        request.setAttribute("regionEnglish", english);

        request.setAttribute(
            "regionDescription",
            description
        );

        request.setAttribute(
            "regionImage",
            "region_" + code + ".jpg"
        );

        request.setAttribute(
            "regionMap",
            "hokkaido".equals(code)
                ? "北海道.png"
                : code + ".png"
        );

        request.setAttribute(
            "prefectureList",
            Arrays.asList(prefectures)
        );
    }
}