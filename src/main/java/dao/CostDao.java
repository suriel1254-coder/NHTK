package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Date;
import java.math.BigDecimal;
import java.util.ArrayList;
import common.DBConnection;
import dto.CostRegionDto;
import dto.CostCategoryDto;
import dto.CostItemDto;
import dto.CostPriceDto;

public class CostDao {
    private static CostDao dao = new CostDao();

    public static CostDao getDao() {
        return dao;
    }

    private CostDao() {
    }

    // 전체 지역 조회
    public ArrayList<CostRegionDto> getRegionList() {
        ArrayList<CostRegionDto> arr = new ArrayList<>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = "SELECT REGION_ID, REGION_NAME, PREFECTURE_NAME, API_AREA_CODE "
                     + "FROM NHTK_COST_REGION ORDER BY REGION_ID";
        try {
            con = DBConnection.getConnection();
            ps = con.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                CostRegionDto dto = new CostRegionDto(rs.getInt("REGION_ID"), rs.getString("REGION_NAME"), rs.getString("PREFECTURE_NAME"), rs.getString("API_AREA_CODE"));
                arr.add(dto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeDB(con, ps, rs);
        }
        return arr;
    }

    // 지방별 도도부현 조회
    public ArrayList<CostRegionDto> getPrefectureList(String regionName) {
        ArrayList<CostRegionDto> arr = new ArrayList<>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = "SELECT REGION_ID, REGION_NAME, PREFECTURE_NAME, API_AREA_CODE "
                     + "FROM NHTK_COST_REGION WHERE REGION_NAME = ? ORDER BY REGION_ID";
        try {
            con = DBConnection.getConnection();
            ps = con.prepareStatement(query);
            ps.setString(1, regionName);
            rs = ps.executeQuery();
            while (rs.next()) {
                CostRegionDto dto = new CostRegionDto(rs.getInt("REGION_ID"), rs.getString("REGION_NAME"), rs.getString("PREFECTURE_NAME"), rs.getString("API_AREA_CODE"));
                arr.add(dto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeDB(con, ps, rs);
        }
        return arr;
    }

    // 전체 카테고리 조회
    public ArrayList<CostCategoryDto> getCategoryList() {
        ArrayList<CostCategoryDto> arr = new ArrayList<>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = "SELECT CATEGORY_ID, CATEGORY_NAME FROM NHTK_COST_CATEGORY ORDER BY CATEGORY_ID";
        try {
            con = DBConnection.getConnection();
            ps = con.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                CostCategoryDto dto = new CostCategoryDto(rs.getInt("CATEGORY_ID"), rs.getString("CATEGORY_NAME"));
                arr.add(dto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeDB(con, ps, rs);
        }
        return arr;
    }

    // 카테고리별 품목 조회
    public ArrayList<CostItemDto> getItemList(int categoryId) {
        ArrayList<CostItemDto> arr = new ArrayList<>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = "SELECT ITEM_ID, CATEGORY_ID, ITEM_NAME, ITEM_UNIT, API_ITEM_CODE "
                     + "FROM NHTK_COST_ITEM WHERE CATEGORY_ID = ? ORDER BY ITEM_ID";
        try {
            con = DBConnection.getConnection();
            ps = con.prepareStatement(query);
            ps.setInt(1, categoryId);
            rs = ps.executeQuery();
            while (rs.next()) {
                CostItemDto dto = new CostItemDto(rs.getLong("ITEM_ID"), rs.getInt("CATEGORY_ID"), rs.getString("ITEM_NAME"), rs.getString("ITEM_UNIT"), rs.getString("API_ITEM_CODE"));
                arr.add(dto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeDB(con, ps, rs);
        }
        return arr;
    }

    // 품목 검색
    public ArrayList<CostItemDto> searchItem(int categoryId, String search) {
        ArrayList<CostItemDto> arr = new ArrayList<>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = "SELECT ITEM_ID, CATEGORY_ID, ITEM_NAME, ITEM_UNIT, API_ITEM_CODE "
                     + "FROM NHTK_COST_ITEM WHERE CATEGORY_ID = ? AND ITEM_NAME LIKE ? ORDER BY ITEM_ID";
        try {
            con = DBConnection.getConnection();
            ps = con.prepareStatement(query);
            ps.setInt(1, categoryId);
            ps.setString(2, "%" + search + "%");
            rs = ps.executeQuery();
            while (rs.next()) {
                CostItemDto dto = new CostItemDto(rs.getLong("ITEM_ID"), rs.getInt("CATEGORY_ID"), rs.getString("ITEM_NAME"), rs.getString("ITEM_UNIT"), rs.getString("API_ITEM_CODE"));
                arr.add(dto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeDB(con, ps, rs);
        }
        return arr;
    }

    // 지역별 월간 물가 조회
    public ArrayList<CostPriceDto> getPriceList(int regionId, Date surveyMonth) {
        ArrayList<CostPriceDto> arr = new ArrayList<>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = "SELECT REGION_ID, ITEM_ID, SURVEY_MONTH, PRICE, UPDATED_DATE "
                     + "FROM NHTK_COST_PRICE WHERE REGION_ID = ? "
                     + "AND SURVEY_MONTH = TRUNC(?, 'MM') ORDER BY ITEM_ID";
        try {
            con = DBConnection.getConnection();
            ps = con.prepareStatement(query);
            ps.setInt(1, regionId);
            ps.setDate(2, surveyMonth);
            rs = ps.executeQuery();
            while (rs.next()) {
                CostPriceDto dto = new CostPriceDto(rs.getInt("REGION_ID"), rs.getLong("ITEM_ID"), rs.getDate("SURVEY_MONTH"), rs.getBigDecimal("PRICE"), rs.getDate("UPDATED_DATE"));
                arr.add(dto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeDB(con, ps, rs);
        }
        return arr;
    }

    // 품목별 월간 가격 추이 조회
    public ArrayList<CostPriceDto> getPriceHistory(int regionId, long itemId) {
        ArrayList<CostPriceDto> arr = new ArrayList<>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = "SELECT REGION_ID, ITEM_ID, SURVEY_MONTH, PRICE, UPDATED_DATE "
                     + "FROM NHTK_COST_PRICE WHERE REGION_ID = ? AND ITEM_ID = ? ORDER BY SURVEY_MONTH";
        try {
            con = DBConnection.getConnection();
            ps = con.prepareStatement(query);
            ps.setInt(1, regionId);
            ps.setLong(2, itemId);
            rs = ps.executeQuery();
            while (rs.next()) {
                CostPriceDto dto = new CostPriceDto(rs.getInt("REGION_ID"), rs.getLong("ITEM_ID"), rs.getDate("SURVEY_MONTH"), rs.getBigDecimal("PRICE"), rs.getDate("UPDATED_DATE"));
                arr.add(dto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeDB(con, ps, rs);
        }
        return arr;
    }

    // API 지역 코드로 지역 번호 조회
    public int getRegionId(String apiAreaCode) throws Exception {
        String query = "SELECT REGION_ID FROM NHTK_COST_REGION WHERE API_AREA_CODE = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setString(1, apiAreaCode);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("REGION_ID");
                }
            }
        }
        return -1;
    }

    // API 품목 코드로 품목 번호 조회
    public long getItemId(String apiItemCode) throws Exception {
        String query = "SELECT ITEM_ID FROM NHTK_COST_ITEM WHERE API_ITEM_CODE = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setString(1, apiItemCode);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getLong("ITEM_ID");
                }
            }
        }
        return -1;
    }

    // API 품목 등록 및 갱신
    public void saveItem(int categoryId, String itemName, String itemUnit, String apiItemCode) throws Exception {
        String query = "MERGE INTO NHTK_COST_ITEM T "
                     + "USING (SELECT ? API_ITEM_CODE, ? CATEGORY_ID, ? ITEM_NAME, ? ITEM_UNIT FROM DUAL) S "
                     + "ON (T.API_ITEM_CODE = S.API_ITEM_CODE) "
                     + "WHEN MATCHED THEN UPDATE SET "
                     + "T.CATEGORY_ID = S.CATEGORY_ID, T.ITEM_NAME = S.ITEM_NAME, T.ITEM_UNIT = S.ITEM_UNIT "
                     + "WHEN NOT MATCHED THEN INSERT "
                     + "(ITEM_ID, CATEGORY_ID, ITEM_NAME, ITEM_UNIT, API_ITEM_CODE) "
                     + "VALUES (NHTK_COST_ITEM_SEQ.NEXTVAL, S.CATEGORY_ID, S.ITEM_NAME, S.ITEM_UNIT, S.API_ITEM_CODE)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            con.setAutoCommit(false);
            try {
                ps.setString(1, apiItemCode);
                ps.setInt(2, categoryId);
                ps.setString(3, itemName);
                ps.setString(4, itemUnit);
                ps.executeUpdate();
                con.commit();
            } catch (Exception e) {
                con.rollback();
                throw e;
            }
        }
    }

    // 단일 가격 저장
    public void savePrice(int regionId, long itemId, Date surveyMonth, BigDecimal price) throws Exception {
        ArrayList<CostPriceDto> arr = new ArrayList<>();
        arr.add(new CostPriceDto(regionId, itemId, surveyMonth, price, null));
        savePriceBatch(arr);
    }

    // 지역별 물가 데이터 일괄 저장
    public void savePriceBatch(ArrayList<CostPriceDto> prices) throws Exception {
        if (prices == null || prices.isEmpty()) {
            return;
        }
        String query = "MERGE INTO NHTK_COST_PRICE T "
                     + "USING (SELECT ? REGION_ID, ? ITEM_ID, TRUNC(?, 'MM') SURVEY_MONTH, ? PRICE FROM DUAL) S "
                     + "ON (T.REGION_ID = S.REGION_ID AND T.ITEM_ID = S.ITEM_ID AND T.SURVEY_MONTH = S.SURVEY_MONTH) "
                     + "WHEN MATCHED THEN UPDATE SET T.PRICE = S.PRICE, T.UPDATED_DATE = SYSDATE "
                     + "WHEN NOT MATCHED THEN INSERT "
                     + "(REGION_ID, ITEM_ID, SURVEY_MONTH, PRICE, UPDATED_DATE) "
                     + "VALUES (S.REGION_ID, S.ITEM_ID, S.SURVEY_MONTH, S.PRICE, SYSDATE)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            con.setAutoCommit(false);
            try {
                int count = 0;
                for (CostPriceDto dto : prices) {
                    ps.setInt(1, dto.getRegionId());
                    ps.setLong(2, dto.getItemId());
                    ps.setDate(3, dto.getSurveyMonth());
                    ps.setBigDecimal(4, dto.getPrice());
                    ps.addBatch();
                    count++;
                    if (count % 500 == 0) {
                        ps.executeBatch();
                        ps.clearBatch();
                    }
                }
                if (count % 500 != 0) {
                    ps.executeBatch();
                }
                con.commit();
            } catch (Exception e) {
                con.rollback();
                throw e;
            }
        }
    }

    // 전체 품목 조회
    public ArrayList<CostItemDto> getAllItemList() {
        ArrayList<CostItemDto> arr = new ArrayList<>();
        String query = "SELECT ITEM_ID, CATEGORY_ID, ITEM_NAME, ITEM_UNIT, API_ITEM_CODE "
                     + "FROM NHTK_COST_ITEM ORDER BY CATEGORY_ID, ITEM_ID";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                CostItemDto dto = new CostItemDto(rs.getLong("ITEM_ID"), rs.getInt("CATEGORY_ID"), rs.getString("ITEM_NAME"), rs.getString("ITEM_UNIT"), rs.getString("API_ITEM_CODE"));
                arr.add(dto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return arr;
    }

    // 지역별 최신 조사 연월 조회
    public Date getLatestMonth(int regionId) {
        String query = "SELECT MAX(SURVEY_MONTH) FROM NHTK_COST_PRICE WHERE REGION_ID = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, regionId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDate(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // 지역별 조사 연월 목록 조회
    public ArrayList<Date> getSurveyMonthList(int regionId) {
        ArrayList<Date> arr = new ArrayList<>();
        String query = "SELECT DISTINCT SURVEY_MONTH FROM NHTK_COST_PRICE "
                     + "WHERE REGION_ID = ? ORDER BY SURVEY_MONTH DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, regionId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    arr.add(rs.getDate("SURVEY_MONTH"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return arr;
    }

    // 지역별 전체 물가 데이터 조회
    public ArrayList<CostPriceDto> getRegionPrices(int regionId) throws Exception {
        ArrayList<CostPriceDto> arr = new ArrayList<>();
        String query = "SELECT REGION_ID, ITEM_ID, SURVEY_MONTH, PRICE, UPDATED_DATE "
                     + "FROM NHTK_COST_PRICE WHERE REGION_ID = ? "
                     + "ORDER BY SURVEY_MONTH DESC, ITEM_ID";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, regionId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CostPriceDto dto = new CostPriceDto(rs.getInt("REGION_ID"), rs.getLong("ITEM_ID"), rs.getDate("SURVEY_MONTH"), rs.getBigDecimal("PRICE"), rs.getDate("UPDATED_DATE"));
                    arr.add(dto);
                }
            }
        }
        return arr;
    }
}