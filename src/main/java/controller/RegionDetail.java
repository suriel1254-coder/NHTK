package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import command.region.RegionCommand;
import command.region.RegionDetailCommand;
import common.CommonExecute;

@WebServlet("/RegionDetail")
public class RegionDetail extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public RegionDetail() {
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


        // 기존 지역 공통 정보
        CommonExecute regionCommand =
                new RegionCommand();

        regionCommand.execute(request);


        if (request.getAttribute("regionCode") == null) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST
            );

            return;
        }


        // 지역별 상세 정보
        CommonExecute detailCommand =
                new RegionDetailCommand();

        detailCommand.execute(request);


        if (request.getAttribute("detailCategory") == null) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST
            );

            return;
        }


        request.getRequestDispatcher(
            "/region/region_detail.jsp"
        ).forward(request, response);

    }
}