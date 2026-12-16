package command.community;

import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;
import common.CommunityLogin;
import dao.CommentDao;
import dto.CommentDto;

public class CommentWrite implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        CommentDao dao = new CommentDao();

        // 등록 결과 기본값
        request.setAttribute("t_result", 0);

        // 로그인한 회원 아이디 가져오기
        String loginId =
                CommunityLogin.getLoginId(request);

        // 로그인 여부 확인
        if (loginId == null || loginId.trim().isEmpty()) {

            request.setAttribute("t_error",
                    "ログインが必要です。");

            return;
        }

        try {

            // 댓글을 작성할 게시글 번호
            int postNo = Integer.parseInt(
                    request.getParameter("no"));

            // 댓글 내용 가져오기
            String content =
                    request.getParameter("comment");

            // 댓글 내용 확인
            if (content == null || content.trim().isEmpty()) {

                request.setAttribute("t_error",
                        "コメントを入力してください。");

                return;
            }

            // 댓글 글자 수 확인
            if (content.length() > 1000) {

                request.setAttribute("t_error",
                        "コメントは1000文字以内で入力してください。");

                return;
            }


            // ====================================
            // DTO에 댓글 정보 저장
            // ====================================

            CommentDto dto = new CommentDto();

            dto.setPostNo(postNo);

            dto.setMemberId(loginId);

            dto.setContent(content.trim());


            // ====================================
            // DB 댓글 등록
            // ====================================

            int result =
                    dao.insertComment(dto, loginId);


            // ====================================
            // 등록 결과 전달
            // ====================================

            request.setAttribute("t_result", result);

            request.setAttribute("t_postNo", postNo);

            if (result == 1) {

                request.setAttribute("t_msg",
                        "コメントを登録しました。");

            } else {

                request.setAttribute("t_error",
                        "コメントを登録できませんでした。");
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