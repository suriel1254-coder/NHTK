package command.community;

import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;
import common.CommunityLogin;
import dao.CommentDao;

public class CommentDelete implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        CommentDao dao = new CommentDao();

        request.setAttribute("t_result", 0);

        // 로그인 아이디 확인

        String loginId =
                CommunityLogin.getLoginId(request);

        if (loginId == null || loginId.trim().isEmpty()) {

            request.setAttribute("t_error",
                    "ログインしてください。");

            return;
        }


        // 관리자 권한 확인

        boolean isAdmin =
                CommunityLogin.isAdmin(request);

        if (!isAdmin) {

            request.setAttribute("t_error",
                    "コメントを削除する権限がありません。");

            return;
        }


        try {

            // 게시글 번호 가져오기

            int postNo = Integer.parseInt(
                    request.getParameter("no"));

            // 댓글 번호 가져오기

            int commentNo = Integer.parseInt(
                    request.getParameter("commentNo"));


            // 댓글 삭제 실행

            int result = dao.deleteComment(
                    commentNo,
                    postNo,
                    loginId,
                    isAdmin);


            // 삭제 결과 전달

            request.setAttribute("t_result", result);

            request.setAttribute("t_postNo", postNo);


            if (result == 0) {

                request.setAttribute("t_error",
                        "コメントが存在しません。");
            }

        } catch (NumberFormatException e) {

            request.setAttribute("t_error",
                    "正しい番号を指定してください。");

        } catch (SQLException e) {

            e.printStackTrace();

            request.setAttribute("t_error",
                    "コメントを削除できませんでした。");
        }
    }
}