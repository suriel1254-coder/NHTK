package controller;

import java.io.IOException;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// 지역 선택 페이지: 기존 Region / Guide Servlet과 같은 지역 구분.
@WebServlet("/RegionList")
public class RegionList extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final List<Map<String, Object>> AREAS =
        Collections.unmodifiableList(Arrays.asList(
        area("hokkaido", "北海道", "北海道"),
        area("tohoku", "東北地方", "青森県", "岩手県", "宮城県", "秋田県", "山形県", "福島県"),
        area("kanto", "関東地方", "東京都", "神奈川県", "埼玉県", "千葉県", "茨城県", "栃木県", "群馬県"),
        area("chubu", "中部地方", "新潟県", "富山県", "石川県", "福井県", "山梨県", "長野県"),
        area("tokai", "東海地方", "愛知県", "静岡県", "岐阜県", "三重県"),
        area("kansai", "近畿地方", "大阪府", "京都府", "兵庫県", "滋賀県", "奈良県", "和歌山県"),
        area("chugoku", "中国地方", "鳥取県", "島根県", "岡山県", "広島県", "山口県"),
        area("shikoku", "四国地方", "徳島県", "香川県", "愛媛県", "高知県"),
        area("kyushu", "九州地方", "福岡県", "佐賀県", "長崎県", "熊本県", "大分県", "宮崎県", "鹿児島県"),
        area("okinawa", "沖縄地方", "沖縄県")
        ));

    private static Map<String, Object> area(String key, String name, String... prefectures) {
        Map<String, Object> item = new LinkedHashMap<String, Object>();
        item.put("key", key);
        item.put("name", name);
        item.put("prefectures", Collections.unmodifiableList(Arrays.asList(prefectures)));
        return Collections.unmodifiableMap(item);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");
        request.setAttribute("areas", AREAS);
        request.getRequestDispatcher("/region_list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        doGet(request, response);
    }
}
