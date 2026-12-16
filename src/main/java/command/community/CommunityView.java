package command.community;

import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;
import common.CommunityLogin;
import dao.CommunityDao;
import dao.CommentDao;
import dao.LikeDao;
import dto.CommunityDto;
import dto.CommentDto;

public class CommunityView implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        CommunityDao dao = new CommunityDao();
        CommentDao commentDao = new CommentDao();
        LikeDao likeDao = new LikeDao();

        try {

            // 클릭한 게시글 번호 가져오기
            int postNo = Integer.parseInt(
                    request.getParameter("no"));

            // 요청 종류 가져오기
            String gubun =
                    request.getParameter("t_gubun");


            // ====================================
            // 상세보기인 경우 조회수 증가
            // ====================================

            if ("view".equals(gubun)) {

                dao.increaseHit(postNo);
            }


            // ====================================
            // 게시글 상세 정보 조회
            // ====================================

            CommunityDto dto =
                    dao.getCommunityView(postNo);

            if (dto == null) {

                request.setAttribute("t_error",
                        "投稿が見つかりません。");

                return;
            }


            // ====================================
            // 로그인 및 작성자 확인
            // ====================================

            String loginId =
                    CommunityLogin.getLoginId(request);

            boolean isWriter =
                    CommunityLogin.isWriter(
                            request, dto.getMemberId())
                    && !"notice".equals(dto.getPostType());


            // ====================================
            // 게시글 정보 JSP 전달
            // ====================================

            request.setAttribute("t_dto", dto);

            request.setAttribute("t_loginId", loginId);

            request.setAttribute("t_isWriter", isWriter);

            // 관리자 권한 확인
            boolean isAdmin = CommunityLogin.isAdmin(request);

            // 게시글 삭제 권한 확인
            boolean canDelete = CommunityLogin.canDelete(
                    request, dto.getMemberId());

            // JSP에 권한 정보 전달
            request.setAttribute("t_isAdmin", isAdmin);

            request.setAttribute("t_canDelete", canDelete);

            
            // ====================================
            // 댓글 및 좋아요 기본값 설정
            // ====================================

            ArrayList<CommentDto> comments =
                    new ArrayList<>();

            int likeCount = 0;

            boolean isLiked = false;


            // ====================================
            // 거주 후기 및 자유게시판 상세보기
            // ====================================

            if ("view".equals(gubun)
                    && ("review".equals(dto.getPostType())
                    || "free".equals(dto.getPostType()))) {

                // 댓글 목록 조회
                comments =
                        commentDao.getCommentList(postNo);

                // 좋아요 총개수 조회
                likeCount =
                        likeDao.getLikeCount(postNo);

                // 로그인한 회원의 좋아요 여부 확인
                if (loginId != null
                        && !loginId.trim().isEmpty()) {

                    isLiked =
                            likeDao.isLiked(postNo, loginId);
                }
            }


            // ====================================
            // 댓글 정보 JSP 전달
            // ====================================

            request.setAttribute("t_comments", comments);

            request.setAttribute(
                    "t_commentCount", comments.size());


            // ====================================
            // 좋아요 정보 JSP 전달
            // ====================================

            request.setAttribute(
                    "t_likeCount", likeCount);

            request.setAttribute(
                    "t_isLiked", isLiked);


        } catch (NumberFormatException e) {

            request.setAttribute("t_error",
                    "正しい投稿番号を指定してください。");

        } catch (SQLException e) {

            e.printStackTrace();

            request.setAttribute("t_error",
                    "投稿情報を取得できませんでした。");
        }
    }
}