package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import common.DBConnection;
import dto.CostSimulatorDto;

public class CostSimulatorDao {

    private static final CostSimulatorDao dao =
            new CostSimulatorDao();


    private CostSimulatorDao() {
    }


    public static CostSimulatorDao getDao() {

        return dao;
    }


    // =====================================
    // 1. 회원별 생활비 조회
    // =====================================

    public CostSimulatorDto getSimulator(String memberId)
            throws SQLException {

        String sql =
                "SELECT S.MEMBER_ID, "
                + "S.INCOME, S.SAVING_GOAL, "
                + "S.RENT, S.FOOD, S.UTILITY, "
                + "S.COMMUNICATION, S.TRANSPORT, "
                + "S.DAILY, S.LEISURE, S.ETC, "
                + "S.VERSION_NO, "
                + "TO_CHAR(S.UPDATE_DATE, "
                + "'YYYY-MM-DD HH24:MI') UPDATE_DATE "
                + "FROM NHTK_COST_SIMULATOR S "
                + "JOIN NHTK_MEMBER M "
                + "ON S.MEMBER_ID = M.ID "
                + "WHERE S.MEMBER_ID = ? "
                + "AND M.EXIT_DATE IS NULL";

        try (Connection con = getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setString(1, memberId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    CostSimulatorDto dto =
                            new CostSimulatorDto();

                    dto.setMemberId(
                        rs.getString("MEMBER_ID")
                    );

                    dto.setIncome(
                        rs.getLong("INCOME")
                    );

                    dto.setSavingGoal(
                        rs.getLong("SAVING_GOAL")
                    );

                    dto.setRent(rs.getLong("RENT"));

                    dto.setFood(rs.getLong("FOOD"));

                    dto.setUtility(
                        rs.getLong("UTILITY")
                    );

                    dto.setCommunication(
                        rs.getLong("COMMUNICATION")
                    );

                    dto.setTransport(
                        rs.getLong("TRANSPORT")
                    );

                    dto.setDaily(
                        rs.getLong("DAILY")
                    );

                    dto.setLeisure(
                        rs.getLong("LEISURE")
                    );

                    dto.setEtc(rs.getLong("ETC"));

                    dto.setUpdateDate(
                        rs.getString("UPDATE_DATE")
                    );

                    dto.setVersionNo(
                        rs.getLong("VERSION_NO")
                    );

                    return dto;
                }
            }
        }

        return null;
    }


    // =====================================
    // 2. 신규 저장 및 기존 정보 수정
    // =====================================

    public boolean saveSimulator(CostSimulatorDto dto)
            throws SQLException {

        boolean insert = dto.getVersionNo() == 0;

        String sql;

        if (insert) {

            sql =
                "INSERT INTO NHTK_COST_SIMULATOR "
                + "(INCOME, SAVING_GOAL, RENT, FOOD, "
                + "UTILITY, COMMUNICATION, TRANSPORT, "
                + "DAILY, LEISURE, ETC, MEMBER_ID) "
                + "SELECT ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ID "
                + "FROM NHTK_MEMBER "
                + "WHERE ID = ? "
                + "AND EXIT_DATE IS NULL";

        } else {

            sql =
                "UPDATE NHTK_COST_SIMULATOR SET "
                + "INCOME = ?, "
                + "SAVING_GOAL = ?, "
                + "RENT = ?, "
                + "FOOD = ?, "
                + "UTILITY = ?, "
                + "COMMUNICATION = ?, "
                + "TRANSPORT = ?, "
                + "DAILY = ?, "
                + "LEISURE = ?, "
                + "ETC = ?, "
                + "UPDATE_DATE = SYSDATE, "
                + "VERSION_NO = VERSION_NO + 1 "
                + "WHERE MEMBER_ID = ? "
                + "AND VERSION_NO = ? "
                + "AND EXISTS ("
                + "SELECT 1 FROM NHTK_MEMBER M "
                + "WHERE M.ID = NHTK_COST_SIMULATOR.MEMBER_ID "
                + "AND M.EXIT_DATE IS NULL)";
        }


        try (Connection con = getConnection()) {

            con.setAutoCommit(false);

            try (PreparedStatement ps =
                         con.prepareStatement(sql)) {

                ps.setLong(1, dto.getIncome());

                ps.setLong(2, dto.getSavingGoal());

                ps.setLong(3, dto.getRent());

                ps.setLong(4, dto.getFood());

                ps.setLong(5, dto.getUtility());

                ps.setLong(6, dto.getCommunication());

                ps.setLong(7, dto.getTransport());

                ps.setLong(8, dto.getDaily());

                ps.setLong(9, dto.getLeisure());

                ps.setLong(10, dto.getEtc());

                ps.setString(11, dto.getMemberId());

                if (!insert) {

                    ps.setLong(12, dto.getVersionNo());
                }

                int result = ps.executeUpdate();

                if (result == 1) {

                    con.commit();

                    return true;
                }

                con.rollback();

                return false;

            } catch (SQLException e) {

                con.rollback();

                // 다른 화면에서 먼저 신규 저장한 경우
                if (e.getErrorCode() == 1) {
                    return false;
                }

                throw e;
            }
        }
    }


    // =====================================
    // 3. DB 연결
    // =====================================

    private Connection getConnection()
            throws SQLException {

        Connection con =
                DBConnection.getConnection();

        if (con == null) {

            throw new SQLException(
                "데이터베이스 연결 실패"
            );
        }

        return con;
    }

}