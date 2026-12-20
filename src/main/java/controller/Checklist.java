package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import command.checklist.ChecklistCommand;
import common.CommonExecute;

@WebServlet("/Checklist")
public class Checklist extends HttpServlet {

    private static final long serialVersionUID = 1L;


    public Checklist() {
        super();
    }


    // =====================================
    // GET 요청 제한
    // =====================================

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendError(
            HttpServletResponse.SC_METHOD_NOT_ALLOWED
        );
    }


    // =====================================
    // POST 요청 처리
    // =====================================

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        response.setCharacterEncoding("UTF-8");

        response.setHeader(
            "Cache-Control",
            "no-store"
        );


        // 자동 저장 요청 확인
        String requestType =
                request.getHeader("X-Checklist");

        boolean autoSave =
                "auto".equals(requestType);


        // 처리 구분
        String gubun =
                request.getParameter("t_gubun");


        // 자동 저장 요청 검증
        if (autoSave) {

            if (!"save".equals(gubun)
                    && !"reset".equals(gubun)) {

                response.setStatus(
                    HttpServletResponse.SC_BAD_REQUEST
                );

                return;
            }
        }


        // 기존 Command 실행
        CommonExecute command =
                new ChecklistCommand();

        command.execute(request);


        // =====================================
        // 실시간 자동 저장 처리
        // =====================================

        if (autoSave) {

            String submittedToken =
                    request.getParameter("checkToken");

            String currentToken =
                    (String) request.getAttribute(
                        "checkToken"
                    );


            // 로그인 상태 변경 및 세션 만료
            if (submittedToken == null
                    || !submittedToken.equals(currentToken)) {

                response.setStatus(
                    HttpServletResponse.SC_CONFLICT
                );

                return;
            }


            // 데이터베이스 저장 실패
            if (Boolean.TRUE.equals(
                    request.getAttribute(
                        "checkUnavailable"
                    ))) {

                response.setStatus(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR
                );

                return;
            }


            // 정상 저장 완료
            response.setStatus(
                HttpServletResponse.SC_NO_CONTENT
            );

            return;
        }


        // =====================================
        // 일반 체크리스트 화면 이동
        // =====================================

        response.setContentType(
            "text/html; charset=UTF-8"
        );

        request.getRequestDispatcher(
            "/checklist.jsp"
        ).forward(request, response);
    }
}