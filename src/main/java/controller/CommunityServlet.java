package controller;

import java.io.IOException;
import java.util.UUID;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import command.community.CommunityList;
import command.community.CommunityView;
import command.community.CommunityUpdate;
import command.community.CommunityDelete;
import command.community.CommunityWrite;
import command.community.CommentWrite;
import command.community.CommentDelete;
import command.community.CommunityLike;

import common.CommonExecute;
import common.CommunityLogin;

import dao.LikeDao;
import dto.CommunityDto;

@WebServlet("/community")
public class CommunityServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public CommunityServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String gubun = request.getParameter("t_gubun");

        if (gubun == null || gubun.equals("")) {
            gubun = "list";
        }

        request.setAttribute("t_gubun", gubun);

        String viewPage = "";


        // ====================================
        // 게시글 목록 및 검색
        // ====================================

        if (gubun.equals("list")) {
        	// 관리자 여부 확인 및 JSP 전달
        	request.setAttribute("t_isAdmin",
        	        CommunityLogin.isAdmin(request));
            CommonExecute community =
                    new CommunityList();

            community.execute(request);

            viewPage = "/community/community_main.jsp";
        }


        // ====================================
        // 게시글 상세보기
        // ====================================

        else if (gubun.equals("view")) {

            CommonExecute community =
                    new CommunityView();

            community.execute(request);

            CommunityDto dto =
                    (CommunityDto) request.getAttribute("t_dto");

            if (dto == null) {

                response.sendRedirect(
                        request.getContextPath() + "/community");

                return;
            }

            // 댓글 및 좋아요 요청 토큰 생성

            if (CommunityLogin.isLogin(request)) {

                createCommunityToken(request);
            }


            // 공지사항

            if ("notice".equals(dto.getPostType())) {

                viewPage = "/notice/notice_view.jsp";
            }


            // 거주 후기

            else if ("review".equals(dto.getPostType())) {

                viewPage = "/review/review_view.jsp";
            }


            // 자유게시판

            else if ("free".equals(dto.getPostType())) {

                viewPage = "/free/free_view.jsp";
            }

            else {

                response.sendError(
                        HttpServletResponse.SC_NOT_FOUND);

                return;
            }
        }


        // ====================================
        // 게시글 작성 페이지 이동
        // ====================================

        else if (gubun.equals("writeForm")) {

            if (!CommunityLogin.isLogin(request)) {

                response.sendError(
                        HttpServletResponse.SC_FORBIDDEN);

                return;
            }

            String postType =
                    request.getParameter("postType");

            if (postType != null) {
                postType = postType.trim();
            }

            System.out.println("게시글 종류 : [" + postType + "]");
            System.out.println("관리자 여부 : " + CommunityLogin.isAdmin(request));

            createCommunityToken(request);

            if ("free".equals(postType)) {

                viewPage = "/free/free_write.jsp";

            } else if ("review".equals(postType)) {

                viewPage = "/review/review_write.jsp";

            } else if ("notice".equals(postType)) {

                // 공지사항은 관리자만 작성 가능
                if (!CommunityLogin.isAdmin(request)) {

                    response.sendError(
                            HttpServletResponse.SC_FORBIDDEN);

                    return;
                }

                request.setAttribute("t_isAdmin", true);

                viewPage = "/admin/admin_notice_write.jsp";

            } else {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST);

                return;
            }
        }


        // ====================================
        // 게시글 수정 페이지 이동
        // ====================================

        else if (gubun.equals("updateForm")) {

            if (!CommunityLogin.isLogin(request)) {

                response.sendError(
                        HttpServletResponse.SC_FORBIDDEN);

                return;
            }

            CommonExecute community =
                    new CommunityView();

            community.execute(request);

            CommunityDto dto =
                    (CommunityDto) request.getAttribute("t_dto");

            if (dto == null) {

                response.sendRedirect(
                        request.getContextPath() + "/community");

                return;
            }

         // 공지사항은 관리자만 수정 가능

            if ("notice".equals(dto.getPostType())) {

                if (!CommunityLogin.isAdmin(request)) {

                    response.sendError(
                            HttpServletResponse.SC_FORBIDDEN);

                    return;
                }

                viewPage = "/admin/admin_notice_update.jsp";

            } else {

                // 일반 게시글은 작성자만 수정 가능

                if (!CommunityLogin.isWriter(
                        request, dto.getMemberId())) {

                    response.sendError(
                            HttpServletResponse.SC_FORBIDDEN);

                    return;
                }

                if ("review".equals(dto.getPostType())) {

                    viewPage = "/review/review_update.jsp";

                } else if ("free".equals(dto.getPostType())) {

                    viewPage = "/free/free_update.jsp";

                } else {

                    response.sendError(
                            HttpServletResponse.SC_FORBIDDEN);

                    return;
                }
            }

            // 요청 토큰 생성

        createCommunityToken(request);
        // 잘못된 요청

        }else {

            response.sendError(
                    HttpServletResponse.SC_NOT_FOUND);

            return;
        }


        // JSP 페이지 이동

        RequestDispatcher rd =
                request.getRequestDispatcher(viewPage);

        rd.forward(request, response);
    }


    // ====================================
    // POST 방식 요청 처리
    // ====================================

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String gubun =
                request.getParameter("t_gubun");


        // ====================================
        // 로그인 및 요청 토큰 확인
        // ====================================

        if ("write".equals(gubun)
                || "update".equals(gubun)
                || "delete".equals(gubun)
                || "commentWrite".equals(gubun)
                || "commentDelete".equals(gubun)
                || "like".equals(gubun)) {

            if (!CommunityLogin.isLogin(request)) {

                response.sendError(
                        HttpServletResponse.SC_FORBIDDEN);

                return;
            }

            HttpSession session =
                    request.getSession(false);

            String token =
                    request.getParameter("communityToken");

            if (session == null
                    || token == null
                    || !token.equals(
                        session.getAttribute("communityToken"))) {

                response.sendError(
                        HttpServletResponse.SC_FORBIDDEN);

                return;
            }
        }


        // ====================================
        // 게시글 등록
        // ====================================

        if ("write".equals(gubun)) {

            CommonExecute community =
                    new CommunityWrite();

            community.execute(request);

            Integer result =
                    (Integer) request.getAttribute("t_result");

            if (result != null && result == 1) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/community");

                return;
            }

            sendErrorMessage(request, response,
                    "投稿を登録できませんでした。");

            return;
        }


        // ====================================
        // 게시글 수정
        // ====================================

        else if ("update".equals(gubun)) {

            CommonExecute community =
                    new CommunityUpdate();

            community.execute(request);

            Integer result =
                    (Integer) request.getAttribute("t_result");

            if (result != null && result == 1) {

                int postNo =
                        (Integer) request.getAttribute("t_postNo");

                response.sendRedirect(
                        request.getContextPath()
                        + "/community?t_gubun=view&no="
                        + postNo);

                return;
            }

            sendErrorMessage(request, response,
                    "投稿を更新できませんでした。");

            return;
        }


        // ====================================
        // 게시글 삭제
        // ====================================

        else if ("delete".equals(gubun)) {

            CommonExecute community =
                    new CommunityDelete();

            community.execute(request);

            Integer result =
                    (Integer) request.getAttribute("t_result");

            if (result != null && result == 1) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/community");

                return;
            }

            sendErrorMessage(request, response,
                    "投稿を削除できませんでした。");

            return;
        }


        // ====================================
        // 댓글 등록
        // ====================================

        else if ("commentWrite".equals(gubun)) {

            CommonExecute community =
                    new CommentWrite();

            community.execute(request);

            Integer result =
                    (Integer) request.getAttribute("t_result");

            if (result != null && result == 1) {

                int postNo =
                        (Integer) request.getAttribute("t_postNo");

                response.sendRedirect(
                        request.getContextPath()
                        + "/community?t_gubun=view&no="
                        + postNo
                        + "#comments");

                return;
            }

            sendErrorMessage(request, response,
                    "コメントを登録できませんでした。");

            return;
        }

     // ====================================
     // 관리자 댓글 삭제
     // ====================================

     else if ("commentDelete".equals(gubun)) {

         // 관리자 권한 확인

         if (!CommunityLogin.isAdmin(request)) {

             response.sendError(
                     HttpServletResponse.SC_FORBIDDEN);

             return;
         }

         CommonExecute community =
                 new CommentDelete();

         community.execute(request);

         Integer result =
                 (Integer) request.getAttribute("t_result");

         // 댓글 삭제 성공

         if (result != null && result == 1) {

             int postNo =
                     (Integer) request.getAttribute("t_postNo");

             response.sendRedirect(
                     request.getContextPath()
                     + "/community?t_gubun=view&no="
                     + postNo
                     + "#comments");

             return;
         }

         // 댓글 삭제 실패

         sendErrorMessage(request, response,
                 "コメントを削除できませんでした。");

         return;
     }
        
        // ====================================
        // 좋아요 등록 및 취소
        // ====================================

        else if ("like".equals(gubun)) {

            CommonExecute community =
                    new CommunityLike();

            community.execute(request);

            Integer result =
                    (Integer) request.getAttribute("t_result");

            response.setContentType(
                    "application/json; charset=UTF-8");

            if (result != null && result == 1) {

                int postNo =
                        (Integer) request.getAttribute("t_postNo");

                String loginId =
                        CommunityLogin.getLoginId(request);

                LikeDao likeDao = new LikeDao();

                try {

                    // 변경된 좋아요 개수 조회

                    int likeCount =
                            likeDao.getLikeCount(postNo);

                    // 현재 회원 좋아요 상태 조회

                    boolean liked =
                            likeDao.isLiked(postNo, loginId);

                    // JavaScript로 결과 전달

                    String json =
                            "{\"success\":true,"
                            + "\"likeCount\":" + likeCount + ","
                            + "\"liked\":" + liked + "}";

                    response.getWriter().print(json);

                } catch (java.sql.SQLException e) {

                    e.printStackTrace();

                    response.setStatus(
                            HttpServletResponse.SC_INTERNAL_SERVER_ERROR);

                    response.getWriter().print(
                            "{\"success\":false}");
                }

                return;
            }

            response.setStatus(
                    HttpServletResponse.SC_BAD_REQUEST);

            response.getWriter().print(
                    "{\"success\":false}");

            return;
        }


        // 기존 요청 처리

        else {

            doGet(request, response);
        }
    }


    // ====================================
    // 요청 토큰 생성
    // ====================================

    private void createCommunityToken(
            HttpServletRequest request) {

        HttpSession session = request.getSession();

        if (session.getAttribute("communityToken") == null) {

            session.setAttribute(
                    "communityToken",
                    UUID.randomUUID().toString());
        }
    }


    // ====================================
    // 공통 오류 메시지 처리
    // ====================================

    private void sendErrorMessage(
            HttpServletRequest request,
            HttpServletResponse response,
            String defaultMessage) throws IOException {

        String error =
                (String) request.getAttribute("t_error");

        if (error == null) {

            error = defaultMessage;
        }

        response.setContentType(
                "text/plain; charset=UTF-8");

        response.setStatus(
                HttpServletResponse.SC_BAD_REQUEST);

        response.getWriter().print(error);
    }
}