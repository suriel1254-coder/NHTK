package controller;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import command.member.CMemberLogin;
import command.member.CMemberSave;
import command.member.CMemberIdCheck;
import command.member.CMemberView;
import command.member.CMemberUpdate;
import command.member.CMemberExit;

import common.CommonExecute;

@WebServlet(urlPatterns = {"/Member", "/login"})
public class Member extends HttpServlet {

    private static final long serialVersionUID = 1L;


    public Member() {
        super();
    }


    // =====================================
    // GET 요청 처리
    // =====================================

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        response.setContentType(
            "text/html; charset=UTF-8"
        );

        String servletPath = request.getServletPath();

        String t_gubun = request.getParameter("t_gubun");

        // 로그인 화면
        if ("/login".equals(servletPath)) {

            request.getRequestDispatcher(
                "/member/login.jsp"
            ).forward(request, response);

            return;
        }


        // 회원정보 조회
        if ("view".equals(t_gubun)) {

            memberView(request, response);

            return;
        }


        // 기존 회원가입 화면
        if ("/Member".equals(servletPath)) {

            request.getRequestDispatcher(
                "/member/member_write.jsp"
            ).forward(request, response);

            return;
        }


        response.sendRedirect(
            request.getContextPath() + "/login"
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

        response.setContentType(
            "text/html; charset=UTF-8"
        );

        String t_gubun = request.getParameter("t_gubun");

        CommonExecute execute;


        // =====================================
        // 1. 로그인 화면 이동
        // =====================================

        if ("loginPage".equals(t_gubun)) {

            request.getRequestDispatcher(
                "/member/login.jsp"
            ).forward(request, response);

            return;
        }


        // =====================================
        // 2. 회원가입 화면 이동
        // =====================================

        if ("write".equals(t_gubun)) {

            request.getRequestDispatcher(
                "/member/member_write.jsp"
            ).forward(request, response);

            return;
        }


        // =====================================
        // 3. 로그인 처리
        // =====================================

        if ("login".equals(t_gubun)) {

            execute = new CMemberLogin();

            execute.execute(request);

            boolean result = Boolean.TRUE.equals(
                request.getAttribute("t_result")
            );

            // 로그인 성공 메시지
            if (result) {

                request.setAttribute(
                    "t_msg",
                    "ログインしました。"
                );
            }

            setMessage(request);

            if (result) {

                // 로그인 성공 후 메인 화면 이동
                response.sendRedirect(
                    request.getContextPath() + "/Index"
                );

            } else {

                // 로그인 실패
                response.sendRedirect(
                    request.getContextPath() + "/login"
                );
            }

            return;
        }


        // =====================================
        // 4. 회원가입 처리
        // =====================================

        if ("save".equals(t_gubun)) {

            execute = new CMemberSave();

            execute.execute(request);

            boolean result = Boolean.TRUE.equals(
                request.getAttribute("t_result")
            );

            setMessage(request);

            if (result) {

                // 회원가입 성공 후 로그인 화면 이동
                response.sendRedirect(
                    request.getContextPath() + "/login"
                );

            } else {

                // 회원가입 실패 후 회원가입 화면 이동
                response.sendRedirect(
                    request.getContextPath() + "/Member"
                );
            }

            return;
        }


        // =====================================
        // 5. 아이디 중복 확인
        // =====================================

        if ("idCheck".equals(t_gubun)) {

            // 아이디 중복확인 결과를 문자열로 반환
            response.setContentType("text/plain; charset=UTF-8");

            execute = new CMemberIdCheck();

            execute.execute(request);

            String code = (String) request.getAttribute("t_code");

            response.getWriter().write(
                code == null ? "ERROR" : code
            );

            return;
        }


        // =====================================
        // 6. 회원정보 조회
        // =====================================

        if ("view".equals(t_gubun)) {

            memberView(request, response);

            return;
        }


        // =====================================
        // 7. 회원정보 수정
        // =====================================

        if ("update".equals(t_gubun)) {

            execute = new CMemberUpdate();

            execute.execute(request);

            setMessage(request);

            response.sendRedirect(
                request.getContextPath()
                + "/Member?t_gubun=view"
            );

            return;
        }


        // =====================================
        // 8. 회원 탈퇴
        // =====================================

        if ("exit".equals(t_gubun)) {

            execute = new CMemberExit();

            execute.execute(request);

            setMessage(request);

            response.sendRedirect(
                request.getContextPath() + "/login"
            );

            return;
        }


        // =====================================
        // 9. 로그아웃 처리
        // =====================================

        if ("logout".equals(t_gubun)) {

            // 현재 로그인 세션 종료
            HttpSession session = request.getSession(false);

            if (session != null) {

                session.invalidate();

            }

            // 로그아웃 메시지 저장
            HttpSession newSession = request.getSession(true);

            newSession.setAttribute(
                "memberMessage",
                "ログアウトしました。"
            );

            // 로그아웃 후 메인 화면 이동
            response.sendRedirect(
                request.getContextPath() + "/Index"
            );

            return;
        }


        // =====================================
        // 10. 잘못된 요청
        // =====================================

        response.sendRedirect(
            request.getContextPath() + "/login"
        );
    }


    // =====================================
    // 회원정보 조회 공통 처리
    // =====================================

    private void memberView(HttpServletRequest request,
                            HttpServletResponse response)
            throws ServletException, IOException {

        CommonExecute execute = new CMemberView();

        execute.execute(request);

        boolean result = Boolean.TRUE.equals(
            request.getAttribute("t_result")
        );

        if (result) {

            request.getRequestDispatcher(
                "/member/member_view.jsp"
            ).forward(request, response);

        } else {

            setMessage(request);

            response.sendRedirect(
                request.getContextPath() + "/login"
            );
        }
    }


    // =====================================
    // 실행 결과 메시지 세션 저장
    // =====================================

    private void setMessage(HttpServletRequest request) {

        String message =
                (String) request.getAttribute("t_msg");

        if (message != null) {

            HttpSession session = request.getSession();

            session.setAttribute(
                "memberMessage",
                message
            );
        }
    }

}