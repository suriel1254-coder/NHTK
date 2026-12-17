package common;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

public class CommunityLogin {

    // ====================================
    // 실제 로그인 아이디 확인
    // ====================================

    private static String getSessionLoginId(
            HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session != null) {

            Object value = session.getAttribute("loginId");

            if (value instanceof String) {

                String loginId = (String) value;

                if (!loginId.trim().isEmpty()) {

                    return loginId;
                }
            }
        }

        return null;
    }


    // ====================================
    // 로컬 환경에서만 임시 로그인 허용
    // ====================================

    private static String getTestMode(
            HttpServletRequest request) {

        String address = request.getRemoteAddr();

        if (!"127.0.0.1".equals(address)
                && !"0:0:0:0:0:0:0:1".equals(address)
                && !"::1".equals(address)) {

            return "off";
        }

        String mode = System.getenv("NHTK_TEST_LOGIN");

        return mode == null ? "off" : mode.trim();
    }


    // ====================================
    // 현재 로그인한 회원 아이디 가져오기
    // ====================================

    public static String getLoginId(
            HttpServletRequest request) {

        // 실제 로그인 정보 우선 확인

        String loginId = getSessionLoginId(request);

        if (loginId != null) {

            return loginId;
        }

        // 임시 로그인 설정 확인

        String mode = getTestMode(request);

        // 일반 회원 테스트

        if ("true".equalsIgnoreCase(mode)
                || "user".equalsIgnoreCase(mode)) {

            return "test02";
        }

        // 관리자 테스트

        if ("admin".equalsIgnoreCase(mode)) {

            return "admin";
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

        // 실제 로그인 상태의 관리자 권한 확인

        if (getSessionLoginId(request) != null) {

            HttpSession session = request.getSession(false);

            return session != null
                    && Boolean.TRUE.equals(
                        session.getAttribute("isAdmin"));
        }

        // 로컬 관리자 테스트

        return "admin".equalsIgnoreCase(
                getTestMode(request));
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