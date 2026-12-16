package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import command.guide.GuideDetailCommand;
import common.CommonExecute;

@WebServlet("/GuideDetail")
public class GuideDetail extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public GuideDetail() {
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

        CommonExecute command =
                new GuideDetailCommand();

        command.execute(request);

        String view =
                (String) request.getAttribute("view");

        if (view == null) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST
            );

            return;
        }

        RequestDispatcher dispatcher =
                request.getRequestDispatcher(view);

        dispatcher.forward(request, response);
    }
}