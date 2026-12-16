package command.community;

import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;
import common.CommunityLogin;
import dao.LikeDao;

public class CommunityLike implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        LikeDao dao = new LikeDao();

        String loginId = CommunityLogin.getLoginId(request);

        request.setAttribute("t_result", 0);

        // 로그인 여부 확인
        if (loginId == null || loginId.trim().isEmpty()) {

            request.setAttribute("t_error",
                    "ログインしてください。");

            return;
        }

        try {

            // 게시글 번호 가져오기
            int postNo = Integer.parseInt(
                    request.getParameter("no"));

            request.setAttribute("t_postNo", postNo);

            // 기존 좋아요 여부 확인
            boolean liked = dao.isLiked(postNo, loginId);

            int result;

            if (liked) {

                // 이미 눌렀으면 취소
                result = dao.deleteLike(postNo, loginId);

            } else {

                // 누르지 않았으면 등록
                result = dao.insertLike(postNo, loginId);
            }

            request.setAttribute("t_result", result);

            if (result == 0) {

                request.setAttribute("t_error",
                        "いいねの処理に失敗しました。");
            }

        } catch (NumberFormatException e) {

            request.setAttribute("t_error",
                    "正しい投稿番号を指定してください。");

        } catch (SQLException e) {

            e.printStackTrace();

            request.setAttribute("t_error",
                    "データベースエラーが発生しました。");
        }
    }
}