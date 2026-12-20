package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import command.cost.CostSimulatorCommand;
import common.CommonExecute;

@WebServlet("/CostSimulator")
public class CostSimulator extends HttpServlet {

    private static final long serialVersionUID = 1L;


    public CostSimulator() {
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

        response.setHeader(
            "Cache-Control",
            "no-store"
        );

        CommonExecute command =
                new CostSimulatorCommand();

        command.execute(request);

        request.getRequestDispatcher(
            "/cost_simulator.jsp"
        ).forward(request, response);
    }
}