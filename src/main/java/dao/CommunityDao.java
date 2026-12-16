package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import common.DBConnection;
import dto.CommunityDto;

public class CommunityDao {

    // ====================================
    // 커뮤니티 전체 게시글 목록 조회
    // ====================================

    public ArrayList<CommunityDto> getCommunityList()
            throws SQLException {

        return getCommunityList("", "", "");
    }

    // ====================================
    // 게시글 목록 조회 및 검색
    // ====================================

    public ArrayList<CommunityDto> getCommunityList(
            String category,
            String region,
            String keyword) throws SQLException {

        ArrayList<CommunityDto> dtos = new ArrayList<>();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        // 검색 조건이 없을 경우 빈 문자열 처리
        if (category == null) category = "";
        if (region == null) region = "";
        if (keyword == null) keyword = "";

        category = category.trim();
        region = region.trim();
        keyword = keyword.trim();

        String query =

              " SELECT C.POST_NO, "
            + "        C.POST_TYPE, "
            + "        C.MEMBER_ID, "
            + "        C.CATEGORY, "
            + "        C.REGION, "
            + "        C.TITLE, "
            + "        C.HIT, "

            + "        (SELECT COUNT(*) "
            + "         FROM NHTK_COMMENT CM "
            + "         WHERE CM.POST_NO = C.POST_NO) AS COMMENT_COUNT, "

            + "        (SELECT COUNT(*) "
            + "         FROM NHTK_LIKE LK "
            + "         WHERE LK.POST_NO = C.POST_NO) AS LIKE_COUNT, "

            + "        C.VISIBILITY, "
            + "        C.PINNED, "
            + "        TO_CHAR(C.REG_DATE, 'YYYY.MM.DD') AS REG_DATE, "
            + "        R.PREFECTURE, "
            + "        R.AREA, "
            + "        R.PURPOSE, "
            + "        R.PERIOD, "
            + "        R.RENT, "
            + "        R.LIVING_COST, "
            + "        R.RATING "

            + " FROM NHTK_COMMUNITY C "

            + " LEFT JOIN NHTK_REVIEW R "
            + " ON C.POST_NO = R.POST_NO "

            + " WHERE C.VISIBILITY = 'Y' ";

        // 카테고리 검색
        if (!category.isEmpty()) {

            query += " AND C.CATEGORY = ? ";
        }

        // 지역 검색
        if (!region.isEmpty()) {

            query += " AND C.REGION = ? ";
        }

        // 키워드 검색 (제목 또는 본문)
        if (!keyword.isEmpty()) {

            query += " AND ( "
                   + " INSTR(UPPER(C.TITLE), UPPER(?)) > 0 "
                   + " OR INSTR(UPPER(C.CONTENT), UPPER(?)) > 0 "
                   + " ) ";
        }

        // 상단 고정 게시글 우선, 최신순 정렬
        query += " ORDER BY C.PINNED DESC, "
               + "          C.POST_NO DESC ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            int index = 1;

            // 카테고리 값 전달
            if (!category.isEmpty()) {

                ps.setString(index++, category);
            }

            // 지역 값 전달
            if (!region.isEmpty()) {

                ps.setString(index++, region);
            }

            // 키워드 값 전달
            if (!keyword.isEmpty()) {

                ps.setString(index++, keyword);
                ps.setString(index++, keyword);
            }

            rs = ps.executeQuery();

            while (rs.next()) {

                CommunityDto dto = new CommunityDto();

                // 공통 게시글 정보

                dto.setPostNo(rs.getInt("POST_NO"));

                dto.setPostType(rs.getString("POST_TYPE"));

                dto.setMemberId(rs.getString("MEMBER_ID"));

                dto.setCategory(rs.getString("CATEGORY"));

                dto.setRegion(rs.getString("REGION"));

                dto.setTitle(rs.getString("TITLE"));

                dto.setHit(rs.getInt("HIT"));
                
                // 댓글 수
                dto.setCommentCount(rs.getInt("COMMENT_COUNT"));

                // 좋아요 수
                dto.setLikeCount(rs.getInt("LIKE_COUNT"));

                dto.setVisibility(rs.getString("VISIBILITY"));

                dto.setPinned(rs.getString("PINNED"));

                dto.setRegDate(rs.getString("REG_DATE"));

                // 거주 후기 추가 정보

                dto.setPrefecture(rs.getString("PREFECTURE"));

                dto.setArea(rs.getString("AREA"));

                dto.setPurpose(rs.getString("PURPOSE"));

                dto.setPeriod(rs.getInt("PERIOD"));

                dto.setRent(rs.getInt("RENT"));

                dto.setLivingCost(rs.getInt("LIVING_COST"));

                dto.setRating(rs.getInt("RATING"));

                // 리스트에 게시글 추가

                dtos.add(dto);
            }

        } finally {

            DBConnection.closeDB(con, ps, rs);
        }

        return dtos;
    }

    // ====================================
    // 게시글 상세보기
    // ====================================

    public CommunityDto getCommunityView(int postNo)
            throws SQLException {

        CommunityDto dto = null;

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query =

              " SELECT C.POST_NO, "
            + "        C.POST_TYPE, "
            + "        C.MEMBER_ID, "
            + "        C.CATEGORY, "
            + "        C.REGION, "
            + "        C.TITLE, "
            + "        C.CONTENT, "
            + "        C.HIT, "
            + "        (SELECT COUNT(*) "
            + "         FROM NHTK_COMMENT CM "
            + "         WHERE CM.POST_NO = C.POST_NO) AS COMMENT_COUNT, "
            + "        (SELECT COUNT(*) "
            + "         FROM NHTK_LIKE LK "
            + "         WHERE LK.POST_NO = C.POST_NO) AS LIKE_COUNT, "
            + "        C.VISIBILITY, "
            + "        C.PINNED, "
            + "        TO_CHAR(C.REG_DATE, 'YYYY.MM.DD') AS REG_DATE, "
            + "        TO_CHAR(C.UPDATE_DATE, 'YYYY.MM.DD') AS UPDATE_DATE, "
            + "        R.PREFECTURE, "
            + "        R.AREA, "
            + "        R.PURPOSE, "
            + "        R.PERIOD, "
            + "        R.RENT, "
            + "        R.LIVING_COST, "
            + "        R.RATING "

            + " FROM NHTK_COMMUNITY C "

            + " LEFT JOIN NHTK_REVIEW R "
            + " ON C.POST_NO = R.POST_NO "

            + " WHERE C.POST_NO = ? "
            + " AND C.VISIBILITY = 'Y' ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            // 클릭한 게시글 번호
            ps.setInt(1, postNo);

            rs = ps.executeQuery();

            if (rs.next()) {

                dto = new CommunityDto();

                // 공통 게시글 정보

                dto.setPostNo(rs.getInt("POST_NO"));

                dto.setPostType(rs.getString("POST_TYPE"));

                dto.setMemberId(rs.getString("MEMBER_ID"));

                dto.setCategory(rs.getString("CATEGORY"));

                dto.setRegion(rs.getString("REGION"));

                dto.setTitle(rs.getString("TITLE"));

                dto.setContent(rs.getString("CONTENT"));

                dto.setHit(rs.getInt("HIT"));
                
                // 댓글 개수
                dto.setCommentCount(rs.getInt("COMMENT_COUNT"));

                // 좋아요 개수
                dto.setLikeCount(rs.getInt("LIKE_COUNT"));

                dto.setVisibility(rs.getString("VISIBILITY"));

                dto.setPinned(rs.getString("PINNED"));

                dto.setRegDate(rs.getString("REG_DATE"));

                dto.setUpdateDate(rs.getString("UPDATE_DATE"));

                // 거주 후기 추가 정보

                dto.setPrefecture(rs.getString("PREFECTURE"));

                dto.setArea(rs.getString("AREA"));

                dto.setPurpose(rs.getString("PURPOSE"));

                dto.setPeriod(rs.getInt("PERIOD"));

                dto.setRent(rs.getInt("RENT"));

                dto.setLivingCost(rs.getInt("LIVING_COST"));

                dto.setRating(rs.getInt("RATING"));
            }

        } finally {

            DBConnection.closeDB(con, ps, rs);
        }

        return dto;
    }
    
    // ====================================
    // 거주 후기 수정
    // ====================================

    public int updateReview(CommunityDto dto, String loginId)
            throws SQLException {

        Connection con = null;
        PreparedStatement ps = null;

        int result = 0;

        // 로그인하지 않은 경우 수정 차단
        if (loginId == null || loginId.trim().isEmpty()) {
            return 0;
        }

        // 공통 게시글 수정
        String query1 =

              " UPDATE NHTK_COMMUNITY "
            + " SET CATEGORY = ?, "
            + "     REGION = ?, "
            + "     TITLE = ?, "
            + "     CONTENT = ?, "
            + "     UPDATE_DATE = SYSDATE "
            + " WHERE POST_NO = ? "
            + " AND MEMBER_ID = ? "
            + " AND POST_TYPE = 'review' ";

        // 거주 후기 상세 정보 수정
        // 기존 상세 정보가 없으면 새로 등록

        String query2 =

              " MERGE INTO NHTK_REVIEW R "
            + " USING (SELECT ? AS POST_NO FROM DUAL) S "
            + " ON (R.POST_NO = S.POST_NO) "

            + " WHEN MATCHED THEN "
            + " UPDATE SET "
            + " R.PREFECTURE = ?, "
            + " R.AREA = ?, "
            + " R.PURPOSE = ?, "
            + " R.PERIOD = ?, "
            + " R.RENT = ?, "
            + " R.LIVING_COST = ?, "
            + " R.RATING = ? "

            + " WHEN NOT MATCHED THEN "
            + " INSERT ( "
            + " POST_NO, PREFECTURE, AREA, PURPOSE, "
            + " PERIOD, RENT, LIVING_COST, RATING "
            + " ) VALUES ( "
            + " S.POST_NO, ?, ?, ?, ?, ?, ?, ? "
            + " ) ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException("DB 연결 실패");
            }

            // 자동 커밋 해제
            con.setAutoCommit(false);

            // ====================================
            // 1. 공통 게시글 수정
            // ====================================

            ps = con.prepareStatement(query1);

            ps.setString(1, dto.getCategory());
            ps.setString(2, dto.getRegion());
            ps.setString(3, dto.getTitle());
            ps.setString(4, dto.getContent());
            ps.setInt(5, dto.getPostNo());
            ps.setString(6, loginId);

            result = ps.executeUpdate();

            // 작성자가 아니거나 게시글이 없는 경우
            if (result != 1) {

                con.rollback();

                return 0;
            }

            ps.close();

            // ====================================
            // 2. 거주 후기 상세 정보 수정
            // ====================================

            ps = con.prepareStatement(query2);

            // 게시글 번호
            ps.setInt(1, dto.getPostNo());

            // 기존 데이터 수정
            ps.setString(2, dto.getPrefecture());
            ps.setString(3, dto.getArea());
            ps.setString(4, dto.getPurpose());
            ps.setInt(5, dto.getPeriod());
            ps.setInt(6, dto.getRent());
            ps.setInt(7, dto.getLivingCost());
            ps.setInt(8, dto.getRating());

            // 기존 데이터가 없는 경우 등록
            ps.setString(9, dto.getPrefecture());
            ps.setString(10, dto.getArea());
            ps.setString(11, dto.getPurpose());
            ps.setInt(12, dto.getPeriod());
            ps.setInt(13, dto.getRent());
            ps.setInt(14, dto.getLivingCost());
            ps.setInt(15, dto.getRating());

            int reviewResult = ps.executeUpdate();

            if (reviewResult != 1) {

                con.rollback();

                return 0;
            }

            // 두 테이블 모두 수정 성공
            con.commit();

            return 1;

        } catch (SQLException e) {

            // 오류 발생 시 수정 내용 전체 취소
            if (con != null) {
                con.rollback();
            }

            throw e;

        } finally {

            DBConnection.closeDB(con, ps, null);
        }
    }
    // ====================================
    // 커뮤니티 게시글 삭제
    // 거주 후기 및 자유게시판 공통
    // ====================================

 // ====================================
 // 기존 일반 회원 게시글 삭제
 // ====================================

 public int deleteCommunity(int postNo, String loginId)
         throws SQLException {

     return deleteCommunity(postNo, loginId, false);
 }


 // ====================================
 // 일반 회원 및 관리자 게시글 삭제
 // ====================================

 public int deleteCommunity(int postNo,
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

    	      " DELETE FROM NHTK_COMMUNITY "
    	    + " WHERE POST_NO = ? ";

    	if (isAdmin) {

    	    query += " AND POST_TYPE IN ('review', 'free', 'notice') ";

    	} else {

    	    query += " AND POST_TYPE IN ('review', 'free') "
    	           + " AND MEMBER_ID = ? ";
    	}


     try {

         con = DBConnection.getConnection();

         if (con == null) {

             throw new SQLException("DB 연결 실패");
         }

         ps = con.prepareStatement(query);

         // 삭제할 게시글 번호

         ps.setInt(1, postNo);


         // 일반 회원인 경우 작성자 확인

         if (!isAdmin) {

             ps.setString(2, loginId);
         }


         // 삭제 실행

         result = ps.executeUpdate();

     } finally {

         DBConnection.closeDB(con, ps, null);
     }

     return result;
 }
    // ====================================
    // 자유게시판 게시글 수정
    // ====================================

    public int updateFree(CommunityDto dto, String loginId)
            throws SQLException {

        Connection con = null;
        PreparedStatement ps = null;

        int result = 0;

        // 로그인 여부 확인
        if (loginId == null || loginId.trim().isEmpty()) {

            return 0;
        }

        String query =

              " UPDATE NHTK_COMMUNITY "
            + " SET CATEGORY = ?, "
            + "     REGION = ?, "
            + "     TITLE = ?, "
            + "     CONTENT = ?, "
            + "     UPDATE_DATE = SYSDATE "
            + " WHERE POST_NO = ? "
            + " AND MEMBER_ID = ? "
            + " AND POST_TYPE = 'free' ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {

                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            // 수정할 게시글 정보
            ps.setString(1, dto.getCategory());
            ps.setString(2, dto.getRegion());
            ps.setString(3, dto.getTitle());
            ps.setString(4, dto.getContent());

            // 게시글 번호 및 작성자 확인
            ps.setInt(5, dto.getPostNo());
            ps.setString(6, loginId);

            // 수정 실행
            result = ps.executeUpdate();

        } finally {

            DBConnection.closeDB(con, ps, null);
        }

        return result;
    }
    // ====================================
    // 자유게시판 게시글 등록
    // ====================================

    public int insertFree(CommunityDto dto, String loginId)
            throws SQLException {

        Connection con = null;
        PreparedStatement ps = null;

        int result = 0;

        // 로그인 여부 확인
        if (loginId == null || loginId.trim().isEmpty()) {

            return 0;
        }

        String query =

              " INSERT INTO NHTK_COMMUNITY ( "
            + "     POST_NO, "
            + "     POST_TYPE, "
            + "     MEMBER_ID, "
            + "     CATEGORY, "
            + "     REGION, "
            + "     TITLE, "
            + "     CONTENT, "
            + "     HIT, "
            + "     VISIBILITY, "
            + "     PINNED, "
            + "     REG_DATE "
            + " ) VALUES ( "
            + "     NHTK_COMMUNITY_SEQ.NEXTVAL, "
            + "     'free', "
            + "     ?, "
            + "     ?, "
            + "     ?, "
            + "     ?, "
            + "     ?, "
            + "     0, "
            + "     'Y', "
            + "     'N', "
            + "     SYSDATE "
            + " ) ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {

                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            // 로그인한 회원 아이디
            ps.setString(1, loginId);

            // 게시글 정보
            ps.setString(2, dto.getCategory());
            ps.setString(3, dto.getRegion());
            ps.setString(4, dto.getTitle());
            ps.setString(5, dto.getContent());

            // 게시글 등록 실행
            result = ps.executeUpdate();

        } finally {

            DBConnection.closeDB(con, ps, null);
        }

        return result;
    }
    // ====================================
    // 거주 후기 게시글 등록
    // ====================================

    public int insertReview(CommunityDto dto, String loginId)
            throws SQLException {

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        int postNo = 0;

        // 로그인 여부 확인
        if (loginId == null || loginId.trim().isEmpty()) {

            return 0;
        }

        // 게시글 번호 생성

        String query1 =
                " SELECT NHTK_COMMUNITY_SEQ.NEXTVAL "
              + " FROM DUAL ";

        // 공통 게시글 등록

        String query2 =

              " INSERT INTO NHTK_COMMUNITY ( "
            + "     POST_NO, "
            + "     POST_TYPE, "
            + "     MEMBER_ID, "
            + "     CATEGORY, "
            + "     REGION, "
            + "     TITLE, "
            + "     CONTENT, "
            + "     HIT, "
            + "     VISIBILITY, "
            + "     PINNED, "
            + "     REG_DATE "
            + " ) VALUES ( "
            + "     ?, "
            + "     'review', "
            + "     ?, "
            + "     ?, "
            + "     ?, "
            + "     ?, "
            + "     ?, "
            + "     0, "
            + "     'Y', "
            + "     'N', "
            + "     SYSDATE "
            + " ) ";

        // 거주 후기 상세 정보 등록

        String query3 =

              " INSERT INTO NHTK_REVIEW ( "
            + "     POST_NO, "
            + "     PREFECTURE, "
            + "     AREA, "
            + "     PURPOSE, "
            + "     PERIOD, "
            + "     RENT, "
            + "     LIVING_COST, "
            + "     RATING "
            + " ) VALUES ( "
            + "     ?, ?, ?, ?, ?, ?, ?, ? "
            + " ) ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {

                throw new SQLException("DB 연결 실패");
            }

            // 자동 커밋 해제
            con.setAutoCommit(false);


            // ====================================
            // 1. 게시글 번호 생성
            // ====================================

            ps = con.prepareStatement(query1);

            rs = ps.executeQuery();

            if (rs.next()) {

                postNo = rs.getInt(1);

            } else {

                con.rollback();

                return 0;
            }

            rs.close();
            ps.close();


            // ====================================
            // 2. 공통 게시글 등록
            // ====================================

            ps = con.prepareStatement(query2);

            ps.setInt(1, postNo);
            ps.setString(2, loginId);
            ps.setString(3, dto.getCategory());
            ps.setString(4, dto.getRegion());
            ps.setString(5, dto.getTitle());
            ps.setString(6, dto.getContent());

            int result1 = ps.executeUpdate();

            if (result1 != 1) {

                con.rollback();

                return 0;
            }

            ps.close();


            // ====================================
            // 3. 거주 후기 상세 정보 등록
            // ====================================

            ps = con.prepareStatement(query3);

            ps.setInt(1, postNo);
            ps.setString(2, dto.getPrefecture());
            ps.setString(3, dto.getArea());
            ps.setString(4, dto.getPurpose());
            ps.setInt(5, dto.getPeriod());
            ps.setInt(6, dto.getRent());
            ps.setInt(7, dto.getLivingCost());
            ps.setInt(8, dto.getRating());

            int result2 = ps.executeUpdate();

            if (result2 != 1) {

                con.rollback();

                return 0;
            }


            // ====================================
            // 4. 두 테이블 모두 등록 성공
            // ====================================

            con.commit();

            dto.setPostNo(postNo);

            return 1;

        } catch (SQLException e) {

            // 오류 발생 시 전체 등록 취소

            if (con != null) {

                con.rollback();
            }

            throw e;

        } finally {

            DBConnection.closeDB(con, ps, rs);
        }
    }
    // ====================================
    // 게시글 조회수 증가
    // ====================================

    public int increaseHit(int postNo)
            throws SQLException {

        Connection con = null;
        PreparedStatement ps = null;

        int result = 0;

        String query =

              " UPDATE NHTK_COMMUNITY "
            + " SET HIT = NVL(HIT, 0) + 1 "
            + " WHERE POST_NO = ? "
            + " AND VISIBILITY = 'Y' ";

        try {

            con = DBConnection.getConnection();

            if (con == null) {

                throw new SQLException("DB 연결 실패");
            }

            ps = con.prepareStatement(query);

            ps.setInt(1, postNo);

            result = ps.executeUpdate();

        } finally {

            DBConnection.closeDB(con, ps, null);
        }

        return result;
    }
 // ====================================
 // 관리자 공지사항 수정
 // ====================================

 public int updateNotice(
         CommunityDto dto,
         String loginId,
         boolean isAdmin)
         throws SQLException {

     Connection con = null;
     PreparedStatement ps = null;

     int result = 0;

     // 로그인 및 관리자 권한 확인

     if (loginId == null
             || loginId.trim().isEmpty()
             || !isAdmin) {

         return 0;
     }


     String query =

           " UPDATE NHTK_COMMUNITY "
         + " SET TITLE = ?, "
         + "     CONTENT = ?, "
         + "     VISIBILITY = ?, "
         + "     PINNED = ?, "
         + "     UPDATE_DATE = SYSDATE "
         + " WHERE POST_NO = ? "
         + " AND POST_TYPE = 'notice' ";


     try {

         con = DBConnection.getConnection();

         if (con == null) {

             throw new SQLException("DB 연결 실패");
         }

         ps = con.prepareStatement(query);

         // 제목
         ps.setString(1, dto.getTitle());

         // 본문
         ps.setString(2, dto.getContent());

         // 공개 여부
         ps.setString(3, dto.getVisibility());

         // 상단 고정 여부
         ps.setString(4, dto.getPinned());

         // 게시글 번호
         ps.setInt(5, dto.getPostNo());


         // 수정 실행
         result = ps.executeUpdate();

     } finally {

         DBConnection.closeDB(con, ps, null);
     }

     return result;
 }
//====================================
//관리자 공지사항 등록
//====================================

public int insertNotice(
      CommunityDto dto,
      String loginId,
      boolean isAdmin)
      throws SQLException {

  Connection con = null;
  PreparedStatement ps = null;

  int result = 0;

  // 로그인 및 관리자 권한 확인

  if (loginId == null
          || loginId.trim().isEmpty()
          || !isAdmin) {

      return 0;
  }

  String query =

        " INSERT INTO NHTK_COMMUNITY ( "
      + " POST_NO, "
      + " POST_TYPE, "
      + " MEMBER_ID, "
      + " TITLE, "
      + " CONTENT, "
      + " VISIBILITY, "
      + " PINNED, "
      + " HIT, "
      + " REG_DATE "
      + " ) VALUES ( "
      + " NHTK_COMMUNITY_SEQ.NEXTVAL, "
      + " 'notice', "
      + " ?, ?, ?, ?, ?, "
      + " 0, "
      + " SYSDATE "
      + " ) ";

  try {

      con = DBConnection.getConnection();

      if (con == null) {

          throw new SQLException("DB 연결 실패");
      }

      ps = con.prepareStatement(query);

      // 관리자 아이디
      ps.setString(1, loginId);

      // 공지사항 제목
      ps.setString(2, dto.getTitle());

      // 공지사항 본문
      ps.setString(3, dto.getContent());

      // 공개 여부
      ps.setString(4, dto.getVisibility());

      // 상단 고정 여부
      ps.setString(5, dto.getPinned());

      // 등록 실행
      result = ps.executeUpdate();

  } finally {

      DBConnection.closeDB(con, ps, null);
  }

  return result;
}
}