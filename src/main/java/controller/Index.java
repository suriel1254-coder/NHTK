package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import command.index.IndexCommand;
import common.CommonExecute;

@WebServlet("/Index")
public class Index extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final CommonExecute indexCommand = new IndexCommand();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        indexCommand.execute(request);

        request.getRequestDispatcher("/index.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        doGet(request, response);
    }
}