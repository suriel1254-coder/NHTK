package controller;

import java.io.IOException;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import command.index.IndexCommand;
import common.CommonExecute;

@WebServlet("/index")
public class IndexServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final CommonExecute indexCommand = new IndexCommand();

    // 인덱스 화면 열기
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        indexCommand.execute(request);

        request.getRequestDispatcher("/index.jsp")
               .forward(request, response);
    }

    // 인덱스, 헤더, 푸터에서 보낸 POST 요청 처리
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String menu = request.getParameter("menu");

        if (menu == null || "home".equals(menu)) {
            doGet(request, response);
            return;
        }

        String page;

        switch (menu) {
            case "region":
                indexCommand.execute(request);

                Map<?, ?> regions = (Map<?, ?>) request.getServletContext()
                        .getAttribute("nhtkRegionsById");

                Object selected = regions.get(request.getParameter("area"));

                if (selected == null) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST);
                    return;
                }

                request.setAttribute("selectedRegion", selected);
                page = "/region.jsp";
                break;

            case "cost":
                page = "/CostServlet";
                break;

            case "checklist":
                page = "/checklist.jsp";
                break;

            case "community":
                page = "/community.jsp";
                break;

            case "login":
                page = "/login.jsp";
                break;

            default:
                response.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
        }

        request.getRequestDispatcher(page).forward(request, response);
    }
}