package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import common.DBConnection;

public class ChecklistDao {

    private static final ChecklistDao dao =
            new ChecklistDao();

    private ChecklistDao() {
    }

    public static ChecklistDao getDao() {
        return dao;
    }


    // =====================================
    // 1. 회원별 체크리스트 조회
    // =====================================

    public String getChecklist(String id)
            throws SQLException {

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql =
                "SELECT CHECKLIST_DATA "
                + "FROM NHTK_MEMBER "
                + "WHERE ID = ? "
                + "AND EXIT_DATE IS NULL";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException(
                    "데이터베이스 연결 실패"
                );
            }

            ps = con.prepareStatement(sql);

            ps.setString(1, id);

            rs = ps.executeQuery();

            if (rs.next()) {

                String data =
                        rs.getString("CHECKLIST_DATA");

                return data == null ? "" : data;
            }

            throw new SQLException(
                "유효한 회원정보가 없습니다."
            );

        } finally {

            DBConnection.closeDB(con, ps, rs);
        }
    }


    // =====================================
    // 2. 회원별 체크리스트 저장
    // =====================================

    public boolean saveChecklist(String id,
                                 String checklistData)
            throws SQLException {

        Connection con = null;
        PreparedStatement ps = null;

        String sql =
                "UPDATE NHTK_MEMBER SET "
                + "CHECKLIST_DATA = ?, "
                + "CHECKLIST_DATE = SYSDATE "
                + "WHERE ID = ? "
                + "AND EXIT_DATE IS NULL";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException(
                    "데이터베이스 연결 실패"
                );
            }

            ps = con.prepareStatement(sql);

            ps.setString(1, checklistData);
            ps.setString(2, id);

            int result = ps.executeUpdate();

            if (!con.getAutoCommit()) {

                if (result == 1) {
                    con.commit();
                } else {
                    con.rollback();
                }
            }

            return result == 1;

        } catch (SQLException e) {

            if (con != null && !con.getAutoCommit()) {
                con.rollback();
            }

            throw e;

        } finally {

            DBConnection.closeDB(con, ps, null);
        }
    }


    // =====================================
    // 3. 회원별 체크리스트 초기화
    // =====================================

    public boolean resetChecklist(String id)
            throws SQLException {

        return saveChecklist(id, null);
    }
}