package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import command.region.RegionCommand;
import common.CommonExecute;

@WebServlet("/Region")
public class Region extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public Region() {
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

        String region = request.getParameter("region");

        String view;

        if (region == null) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST
            );

            return;
        }

        switch (region) {

            case "hokkaido":

                view = "/region/region_hokkaido.jsp";
                break;

            case "tohoku":

                view = "/region/region_tohoku.jsp";
                break;

            case "kanto":

                view = "/region/region_kanto.jsp";
                break;

            case "chubu":

                view = "/region/region_chubu.jsp";
                break;

            case "tokai":

                view = "/region/region_tokai.jsp";
                break;

            case "kansai":

                view = "/region/region_kansai.jsp";
                break;

            case "chugoku":

                view = "/region/region_chugoku.jsp";
                break;

            case "shikoku":

                view = "/region/region_shikoku.jsp";
                break;

            case "kyushu":

                view = "/region/region_kyushu.jsp";
                break;

            case "okinawa":

                view = "/region/region_okinawa.jsp";
                break;

            default:

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST
                );

                return;
        }

        CommonExecute command = new RegionCommand();

        command.execute(request);

        RequestDispatcher dispatcher =
                request.getRequestDispatcher(view);

        dispatcher.forward(request, response);
    }
}