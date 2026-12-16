package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import common.DBConnection;
import dto.CommentDto;

public class CommentDao {

    // ====================================
    // 댓글 목록 조회
    // ====================================

    public ArrayList<CommentDto> getCommentList(int postNo)
            throws SQLException {

        ArrayList<CommentDto> dtos = new ArrayList<>();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query =

              " SELECT C.COMMENT_NO, "
            + "        C.POST_NO, "
            + "        C.MEMBER_ID, "
            + "        C.CONTENT, "
            + "        TO_CHAR(C.REG_DATE, "
            + "        'YYYY.MM.DD HH24:MI') AS REG_DATE, "
            + "        TO_CHAR(C.UPDATE_DATE, "
            + "        'YYYY.MM.DD HH24:MI') AS UPDATE_DATE "

            + " FROM NHTK_COMMENT C "

            + " JOIN NHTK_COMMUNITY P "
            + " ON C.POST_NO = P.POST_NO "

            + " WHERE C.POST_NO = ? "
            + " AND P.VISIBILITY = 'Y' "
            + " AND P.POST_TYPE IN ('review', 'free') "

            + " ORDER BY C.COMMENT_NO ASC ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            ps.setInt(1, postNo);

            rs = ps.executeQuery();

            while (rs.next()) {

                CommentDto dto = new CommentDto();

                dto.setCommentNo(
                        rs.getInt("COMMENT_NO"));

                dto.setPostNo(
                        rs.getInt("POST_NO"));

                dto.setMemberId(
                        rs.getString("MEMBER_ID"));

                dto.setContent(
                        rs.getString("CONTENT"));

                dto.setRegDate(
                        rs.getString("REG_DATE"));

                dto.setUpdateDate(
                        rs.getString("UPDATE_DATE"));

                dtos.add(dto);
            }

        } finally {

            DBConnection.closeDB(con, ps, rs);
        }

        return dtos;
    }


    // ====================================
    // 댓글 등록
    // ====================================

    public int insertComment(
            CommentDto dto, String loginId)
            throws SQLException {

        Connection con = null;
        PreparedStatement ps = null;

        int result = 0;

        // 로그인 여부 확인

        if (loginId == null || loginId.trim().isEmpty()) {
            return 0;
        }

        // 댓글 내용 확인

        if (dto.getContent() == null
                || dto.getContent().trim().isEmpty()
                || dto.getContent().length() > 1000) {

            return 0;
        }

        String query =

              " INSERT INTO NHTK_COMMENT ( "
            + "     COMMENT_NO, "
            + "     POST_NO, "
            + "     MEMBER_ID, "
            + "     CONTENT, "
            + "     REG_DATE "
            + " ) "

            + " SELECT NHTK_COMMENT_SEQ.NEXTVAL, "
            + "        POST_NO, "
            + "        ?, "
            + "        ?, "
            + "        SYSDATE "

            + " FROM NHTK_COMMUNITY "

            + " WHERE POST_NO = ? "
            + " AND VISIBILITY = 'Y' "
            + " AND POST_TYPE IN ('review', 'free') ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            // 댓글 작성자
            ps.setString(1, loginId);

            // 댓글 내용
            ps.setString(2, dto.getContent().trim());

            // 게시글 번호
            ps.setInt(3, dto.getPostNo());

            result = ps.executeUpdate();

        } finally {

            DBConnection.closeDB(con, ps, null);
        }

        return result;
    }


    // ====================================
    // 댓글 수정
    // ====================================

    public int updateComment(
            CommentDto dto, String loginId)
            throws SQLException {

        Connection con = null;
        PreparedStatement ps = null;

        int result = 0;

        // 로그인 여부 확인

        if (loginId == null || loginId.trim().isEmpty()) {
            return 0;
        }

        // 댓글 내용 확인

        if (dto.getContent() == null
                || dto.getContent().trim().isEmpty()
                || dto.getContent().length() > 1000) {

            return 0;
        }

        String query =

              " UPDATE NHTK_COMMENT C "
            + " SET CONTENT = ?, "
            + "     UPDATE_DATE = SYSDATE "

            + " WHERE C.COMMENT_NO = ? "
            + " AND C.POST_NO = ? "
            + " AND C.MEMBER_ID = ? "

            + " AND EXISTS ( "
            + "     SELECT 1 "
            + "     FROM NHTK_COMMUNITY P "
            + "     WHERE P.POST_NO = C.POST_NO "
            + "     AND P.VISIBILITY = 'Y' "
            + "     AND P.POST_TYPE IN ('review', 'free') "
            + " ) ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            // 수정할 댓글 내용
            ps.setString(1, dto.getContent().trim());

            // 댓글 번호
            ps.setInt(2, dto.getCommentNo());

            // 게시글 번호
            ps.setInt(3, dto.getPostNo());

            // 로그인한 회원 아이디
            ps.setString(4, loginId);

            result = ps.executeUpdate();

        } finally {

            DBConnection.closeDB(con, ps, null);
        }

        return result;
    }


    // ====================================
    // 댓글 삭제
    // ====================================

 // ====================================
 // 기존 일반 회원 댓글 삭제
 // ====================================

 public int deleteComment(
         int commentNo, int postNo, String loginId)
         throws SQLException {

     return deleteComment(
             commentNo, postNo, loginId, false);
 }


 // ====================================
 // 일반 회원 및 관리자 댓글 삭제
 // ====================================

 public int deleteComment(
         int commentNo,
         int postNo,
         String loginId,
         boolean isAdmin)
         throws SQLException {

     Connection con = null;
     PreparedStatement ps = null;

     int result = 0;

     // 로그인 여부 확인

     if (loginId == null || loginId.trim().isEmpty()) {

         return 0;
     }

     String query =

           " DELETE FROM NHTK_COMMENT "
         + " WHERE COMMENT_NO = ? "
         + " AND POST_NO = ? ";


     // 일반 회원은 본인 댓글만 삭제 가능

     if (!isAdmin) {

         query += " AND MEMBER_ID = ? ";
     }


     try {

         con = DBConnection.getConnection();

         if (con == null) {

             throw new SQLException("DB 연결 실패");
         }

         ps = con.prepareStatement(query);

         // 댓글 번호

         ps.setInt(1, commentNo);

         // 게시글 번호

         ps.setInt(2, postNo);


         // 일반 회원인 경우 작성자 확인

         if (!isAdmin) {

             ps.setString(3, loginId);
         }


         // 댓글 삭제 실행

         result = ps.executeUpdate();

     } finally {

         DBConnection.closeDB(con, ps, null);
     }

     return result;
 }
}