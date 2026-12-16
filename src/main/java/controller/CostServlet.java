package controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.json.JSONArray;
import org.json.JSONObject;
import command.cost.CostCommand;
import common.CommonExecute;
import dao.CostDao;
import dto.CostItemDto;
import dto.CostPriceDto;

@WebServlet("/CostServlet")
public class CostServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final CommonExecute costCommand = new CostCommand();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String gubun = request.getParameter("t_gubun");
        if ("data".equals(gubun)) {
            sendData(request, response);
            return;
        }
        costCommand.execute(request);
        request.getRequestDispatcher("/cost.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String gubun = request.getParameter("t_gubun");
        if (gubun == null || gubun.equals("") || gubun.equals("list") || gubun.equals("region")) {
            doGet(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    // 지역별 생활물가 JSON 전달
    private void sendData(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int regionId;
        try {
            regionId = Integer.parseInt(request.getParameter("regionId"));
            if (regionId < 1 || regionId > 47) {
                throw new NumberFormatException();
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        response.setContentType("application/json;charset=UTF-8");
        response.setHeader("Cache-Control", "no-store");
        try {
            CostDao dao = CostDao.getDao();
            Map<Long, CostItemDto> items = new HashMap<>();
            for (CostItemDto item : dao.getAllItemList()) {
                items.put(item.getItemId(), item);
            }
            if (items.isEmpty()) {
                throw new IllegalStateException("품목 데이터 조회 실패");
            }
            JSONArray arr = new JSONArray();
            for (CostPriceDto price : dao.getRegionPrices(regionId)) {
                CostItemDto item = items.get(price.getItemId());
                if (item == null) {
                    continue;
                }
                JSONObject obj = new JSONObject();
                obj.put("regionId", regionId);
                obj.put("itemId", item.getItemId());
                obj.put("categoryId", item.getCategoryId());
                obj.put("itemName", item.getItemName());
                obj.put("unit", item.getItemUnit());
                obj.put("code", item.getApiItemCode());
                obj.put("month", price.getSurveyMonth().toString().substring(0, 7));
                obj.put("price", price.getPrice());
                arr.put(obj);
            }
            response.getWriter().write(arr.toString());
        } catch (Exception e) {
            log("생활물가 데이터 조회 오류", e);
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            JSONObject error = new JSONObject();
            error.put("error", "DB query failed");
            response.getWriter().write(error.toString());
        }
    }
}