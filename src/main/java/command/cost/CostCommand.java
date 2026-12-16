package command.cost;

import java.util.ArrayList;
import javax.servlet.http.HttpServletRequest;
import common.CommonExecute;
import dao.CostDao;
import dto.CostRegionDto;
import dto.CostCategoryDto;

public class CostCommand implements CommonExecute {
    @Override
    public void execute(HttpServletRequest request) {
        CostDao dao = CostDao.getDao();
        String region = request.getParameter("t_region");
        String area = request.getParameter("t_area");
        if (region == null || region.equals("")) {
            region = "東北";
        }
        if (area == null || area.equals("")) {
            area = "青森県";
        }
        ArrayList<CostRegionDto> regionArr = dao.getRegionList();
        ArrayList<CostRegionDto> prefectureArr = dao.getPrefectureList(region);
        ArrayList<CostCategoryDto> categoryArr = dao.getCategoryList();
        request.setAttribute("region", region);
        request.setAttribute("area", area);
        request.setAttribute("regionArr", regionArr);
        request.setAttribute("prefectureArr", prefectureArr);
        request.setAttribute("categoryArr", categoryArr);
    }
}