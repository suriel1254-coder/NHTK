package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import common.DBConnection;

public class LikeDao {

    // ====================================
    // 좋아요 개수 조회
    // ====================================

    public int getLikeCount(int postNo)
            throws SQLException {

        int count = 0;

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query =
              " SELECT COUNT(*) "
            + " FROM NHTK_LIKE "
            + " WHERE POST_NO = ? ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            ps.setInt(1, postNo);

            rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } finally {

            DBConnection.closeDB(con, ps, rs);
        }

        return count;
    }


    // ====================================
    // 로그인한 회원의 좋아요 여부 확인
    // ====================================

    public boolean isLiked(int postNo, String loginId)
            throws SQLException {

        if (loginId == null || loginId.trim().isEmpty()) {
            return false;
        }

        boolean liked = false;

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query =
              " SELECT COUNT(*) "
            + " FROM NHTK_LIKE "
            + " WHERE POST_NO = ? "
            + " AND MEMBER_ID = ? ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            ps.setInt(1, postNo);
            ps.setString(2, loginId);

            rs = ps.executeQuery();

            if (rs.next()) {
                liked = rs.getInt(1) > 0;
            }

        } finally {

            DBConnection.closeDB(con, ps, rs);
        }

        return liked;
    }


    // ====================================
    // 좋아요 등록
    // ====================================

    public int insertLike(int postNo, String loginId)
            throws SQLException {

        if (loginId == null || loginId.trim().isEmpty()) {
            return 0;
        }

        int result = 0;

        Connection con = null;
        PreparedStatement ps = null;

        String query =
              " INSERT INTO NHTK_LIKE "
            + " (POST_NO, MEMBER_ID) "
            + " SELECT POST_NO, ? "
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

            ps.setString(1, loginId);
            ps.setInt(2, postNo);

            result = ps.executeUpdate();

        } catch (SQLException e) {

            // 이미 좋아요를 누른 경우
            if (e.getErrorCode() == 1) {
                return 0;
            }

            throw e;

        } finally {

            DBConnection.closeDB(con, ps, null);
        }

        return result;
    }


    // ====================================
    // 좋아요 취소
    // ====================================

    public int deleteLike(int postNo, String loginId)
            throws SQLException {

        if (loginId == null || loginId.trim().isEmpty()) {
            return 0;
        }

        int result = 0;

        Connection con = null;
        PreparedStatement ps = null;

        String query =
              " DELETE FROM NHTK_LIKE "
            + " WHERE POST_NO = ? "
            + " AND MEMBER_ID = ? ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            ps.setInt(1, postNo);
            ps.setString(2, loginId);

            result = ps.executeUpdate();

        } finally {

            DBConnection.closeDB(con, ps, null);
        }

        return result;
    }
}