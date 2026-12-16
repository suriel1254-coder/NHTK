package command.community;

import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;
import dao.CommunityDao;
import dto.CommunityDto;

public class CommunityList implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        CommunityDao dao = new CommunityDao();

        // 화면에서 검색 조건 가져오기
        String category = request.getParameter("category");
        String region = request.getParameter("region");
        String keyword = request.getParameter("keyword");

        // 검색 조건이 없는 경우 처리
        if (category == null) category = "";
        if (region == null) region = "";
        if (keyword == null) keyword = "";

        try {

            // 검색 조건에 맞는 게시글 목록 조회
            ArrayList<CommunityDto> dtos =
                    dao.getCommunityList(category, region, keyword);

            // 검색 결과를 JSP로 전달
            request.setAttribute("t_dtos", dtos);

            // 검색 후 선택한 조건 유지
            request.setAttribute("t_category", category);
            request.setAttribute("t_region", region);
            request.setAttribute("t_keyword", keyword);

        } catch (SQLException e) {

            e.printStackTrace();

            request.setAttribute("t_dtos",
                    new ArrayList<CommunityDto>());

            request.setAttribute("t_error",
                    "投稿一覧を取得できませんでした。");
        }
    }
}