package command.community;

import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;
import common.CommunityLogin;
import dao.CommunityDao;

public class CommunityDelete implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        CommunityDao dao = new CommunityDao();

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

        try {

            // 삭제할 게시글 번호

            int postNo = Integer.parseInt(
                    request.getParameter("no"));

            // 게시글 삭제 실행

            int result = dao.deleteCommunity(
                    postNo, loginId, isAdmin);

            // 삭제 결과 전달

            request.setAttribute("t_result", result);

            if (result == 0) {

                request.setAttribute("t_error",
                        "削除権限がないか、投稿が存在しません。");
            }

        } catch (NumberFormatException e) {

            request.setAttribute("t_error",
                    "正しい投稿番号を指定してください。");

        } catch (SQLException e) {

            e.printStackTrace();

            request.setAttribute("t_error",
                    "投稿を削除できませんでした。");
        }
    }
}