package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import common.DBConnection;
import common.PasswordUtil;
import dto.MemberDto;

public class MemberDao {

    private static MemberDao dao = new MemberDao();

    private MemberDao() {
    }

    public static MemberDao getDao() {
        return dao;
    }

    // 아이디 중복 확인
    // true: 이미 존재하는 아이디
    // false: 사용 가능한 아이디
    public boolean getIdCheck(String id) {

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql = "select count(*) from NHTK_MEMBER where ID = ?";

        try {
            con = DBConnection.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1) > 0;
            }

        } catch (SQLException e) {
            e.printStackTrace();

        } finally {
            DBConnection.closeDB(con, ps, rs);
        }

        return true;
    }

    // 회원가입 정보 저장
    // 비밀번호는 PBKDF2 방식으로 암호화하여 저장
    public boolean getMemberSave(MemberDto dto) {

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql = "insert into NHTK_MEMBER "
                + "(ID, PASSWORD, NAME, EMAIL, PHONE, PHONE_COUNTRY_CODE, AREA, JP_AREA, REG_DATE) "
                + "values (?, ?, ?, ?, ?, ?, ?, ?, sysdate)";

        try {
            con = DBConnection.getConnection();

            if (con == null) {
                return false;
            }

            ps = con.prepareStatement(sql);

            ps.setString(1, dto.getId());
            ps.setString(2, PasswordUtil.getPasswordHash(dto.getPassword()));
            ps.setString(3, dto.getName());
            ps.setString(4, dto.getEmail());
            ps.setString(5, dto.getPhone());
            ps.setString(6, dto.getPhoneCountryCode());
            ps.setString(7, dto.getArea());
            ps.setString(8, dto.getJp_Area());

            return ps.executeUpdate() == 1;

        } catch (SQLException e) {
            e.printStackTrace();

        } finally {
            DBConnection.closeDB(con, ps, rs);
        }

        return false;
    }

    // 회원정보 조회
    // 탈퇴하지 않은 회원만 조회
    public MemberDto getMember(String id) {

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        MemberDto dto = null;

        String sql = "select ID, PASSWORD, NAME, EMAIL, PHONE, PHONE_COUNTRY_CODE, "
                + "AREA, JP_AREA, "
                + "to_char(REG_DATE, 'YYYY-MM-DD') REG_DATE, "
                + "to_char(UPDATE_DATE, 'YYYY-MM-DD') UPDATE_DATE, "
                + "to_char(EXIT_DATE, 'YYYY-MM-DD') EXIT_DATE "
                + "from NHTK_MEMBER "
                + "where ID = ? and EXIT_DATE is null";

        try {
            con = DBConnection.getConnection();

            if (con == null) {
                return null;
            }

            ps = con.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {

                dto = new MemberDto();

                dto.setId(rs.getString("ID"));
                dto.setPassword(rs.getString("PASSWORD"));
                dto.setName(rs.getString("NAME"));
                dto.setEmail(rs.getString("EMAIL"));
                dto.setPhone(rs.getString("PHONE"));
                dto.setPhoneCountryCode(rs.getString("PHONE_COUNTRY_CODE"));
                dto.setArea(rs.getString("AREA"));
                dto.setJpArea(rs.getString("JP_AREA"));
                dto.setReg_date(rs.getString("REG_DATE"));
                dto.setUpdate_date(rs.getString("UPDATE_DATE"));
                dto.setExit_date(rs.getString("EXIT_DATE"));
            }

        } catch (SQLException e) {
            e.printStackTrace();

        } finally {
            DBConnection.closeDB(con, ps, rs);
        }

        return dto;
    }

    // 회원정보 수정
    // 비밀번호도 PBKDF2 방식으로 암호화하여 저장
    public boolean getMemberUpdate(MemberDto dto) {

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql = "update NHTK_MEMBER set "
                + "PASSWORD = ?, NAME = ?, EMAIL = ?, PHONE = ?, PHONE_COUNTRY_CODE = ?, "
                + "AREA = ?, JP_AREA = ?, UPDATE_DATE = sysdate "
                + "where ID = ? and EXIT_DATE is null";

        try {
            con = DBConnection.getConnection();

            if (con == null) {
                return false;
            }

            ps = con.prepareStatement(sql);

            ps.setString(1, PasswordUtil.getPasswordHash(dto.getPassword()));
            ps.setString(2, dto.getName());
            ps.setString(3, dto.getEmail());
            ps.setString(4, dto.getPhone());
            ps.setString(5, dto.getPhoneCountryCode());
            ps.setString(6, dto.getArea());
            ps.setString(7, dto.getJp_Area());
            ps.setString(8, dto.getId());

            return ps.executeUpdate() == 1;

        } catch (SQLException e) {
            e.printStackTrace();

        } finally {
            DBConnection.closeDB(con, ps, rs);
        }

        return false;
    }

    // 회원 탈퇴
    // 실제 데이터 삭제 대신 EXIT_DATE 기록
    public boolean getMemberExit(String id) {

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql = "update NHTK_MEMBER "
                + "set EXIT_DATE = sysdate "
                + "where ID = ? and EXIT_DATE is null";

        try {
            con = DBConnection.getConnection();

            if (con == null) {
                return false;
            }

            ps = con.prepareStatement(sql);
            ps.setString(1, id);

            return ps.executeUpdate() == 1;

        } catch (SQLException e) {
            e.printStackTrace();

        } finally {
            DBConnection.closeDB(con, ps, rs);
        }

        return false;
    }
}