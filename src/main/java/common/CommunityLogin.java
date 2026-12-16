package common;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

public class CommunityLogin {

    // ====================================
    // 실제 로그인 회원 아이디 가져오기
    // ====================================

    public static String getLoginId(
            HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null) {
            return null;
        }

        Object value = session.getAttribute("sessionId");

        if (value instanceof String) {

            String loginId = (String) value;

            if (!loginId.trim().isEmpty()) {
                return loginId;
            }
        }

        return null;
    }

    // ====================================
    // 로그인 여부 확인
    // ====================================

    public static boolean isLogin(
            HttpServletRequest request) {

        return getLoginId(request) != null;
    }

    // ====================================
    // 게시글 작성자 본인 확인
    // ====================================

    public static boolean isWriter(
            HttpServletRequest request,
            String memberId) {

        String loginId = getLoginId(request);

        return loginId != null
                && loginId.equals(memberId);
    }

	 // ====================================
	 // 관리자 권한 확인
	 // ====================================
	
	 public static boolean isAdmin(
	         HttpServletRequest request) {
	
	     String loginId = getLoginId(request);
	
	     return "manager".equals(loginId);
	 }

    // ====================================
    // 게시글 및 댓글 삭제 권한 확인
    // ====================================

    public static boolean canDelete(
            HttpServletRequest request,
            String memberId) {

        return isWriter(request, memberId)
                || isAdmin(request);
    }
}