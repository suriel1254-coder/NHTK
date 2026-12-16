package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import command.guide.GuideCommand;
import common.CommonExecute;

@WebServlet("/Guide")
public class Guide extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public Guide() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendError(
            HttpServletResponse.SC_METHOD_NOT_ALLOWED
        );
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        response.setContentType(
            "text/html; charset=UTF-8"
        );

        // 지역 선택 처리
        CommonExecute command = new GuideCommand();

        command.execute(request);

        // 선택한 지역의 영문 코드
        String regionKey =
                (String) request.getAttribute("regionKey");

        // 잘못된 지역 요청 처리
        if (regionKey == null) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST
            );

            return;
        }

        // 기존 guide.jsp로 이동
        RequestDispatcher dispatcher =
                request.getRequestDispatcher(
                    "/guide.jsp?region=" + regionKey
                );

        dispatcher.forward(request, response);
    }
}