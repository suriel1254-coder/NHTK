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

@WebServlet(urlPatterns = {"/login", "/Member"})
public class MemberServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String servletPath = request.getServletPath();

        // 로그인 페이지
        if ("/login".equals(servletPath)) {
            request.getRequestDispatcher("/member/login.jsp").forward(request, response);
            return;
        }

        // 회원가입 페이지
        if ("/Member".equals(servletPath)) {
            request.getRequestDispatcher("/member/member_write.jsp").forward(request, response);
            return;
        }

        response.sendRedirect(request.getContextPath() + "/login");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String servletPath = request.getServletPath();
        String t_gubun = request.getParameter("t_gubun");

        HttpSession session = request.getSession();

        CommonExecute execute = null;

        // 회원가입 및 아이디 중복 확인
        if ("/Member".equals(servletPath)) {

            if ("save".equals(t_gubun)) {
                execute = new CMemberSave();
            } else if ("idCheck".equals(t_gubun)) {
                execute = new CMemberIdCheck();
            } else if ("view".equals(t_gubun)) {
                execute = new CMemberView();
            } else if ("update".equals(t_gubun)) {
                execute = new CMemberUpdate();
            } else if ("exit".equals(t_gubun)) {
                execute = new CMemberExit();
            }

            if (execute != null) {
                execute.execute(request);
            }

            // 회원가입
            if ("save".equals(t_gubun)) {
                setMessage(session, request);
                response.sendRedirect(request.getContextPath() + "/Member");
                return;
            }

            // 아이디 중복 확인
            if ("idCheck".equals(t_gubun)) {
                request.getRequestDispatcher("/member/member_write.jsp").forward(request, response);
                return;
            }

            // 회원정보 조회
            if ("view".equals(t_gubun)) {
                if (Boolean.TRUE.equals(request.getAttribute("t_result"))) {
                    request.getRequestDispatcher("/member/member_view.jsp").forward(request, response);
                } else {
                    setMessage(session, request);
                    response.sendRedirect(request.getContextPath() + "/login");
                }
                return;
            }

            // 회원정보 수정
            if ("update".equals(t_gubun)) {
                setMessage(session, request);
                response.sendRedirect(request.getContextPath() + "/Member?t_gubun=view");
                return;
            }

            // 회원 탈퇴
            if ("exit".equals(t_gubun)) {
                setMessage(session, request);
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
        }

        // 로그인
        if ("/login".equals(servletPath)) {

            if ("login".equals(t_gubun)) {
                execute = new CMemberLogin();
                execute.execute(request);

                boolean result = Boolean.TRUE.equals(request.getAttribute("t_result"));

                setMessage(session, request);

                if (result) {
                    response.sendRedirect(request.getContextPath() + "/index");
                } else {
                    response.sendRedirect(request.getContextPath() + "/login");
                }
                return;
            }
        }

        response.sendRedirect(request.getContextPath() + "/login");
    }

    // 실행 결과 메시지 세션 저장
    private void setMessage(HttpSession session, HttpServletRequest request) {

        String message = (String) request.getAttribute("t_msg");

        if (message != null) {
            session.setAttribute("memberMessage", message);
        }
    }
}
