package command.member;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import common.CommonExecute;
import dao.MemberDao;
import dto.MemberDto;
public class CMemberUpdate implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        // 로그인 여부 확인
        if (session == null || session.getAttribute("sessionId") == null) {
            setResult(request, false, "ログインしてください。");
            return;
        }

        String id = (String) session.getAttribute("sessionId");

        String password = trim(request.getParameter("t_password"));
        String name = trim(request.getParameter("t_name"));
        String email = trim(request.getParameter("t_email"));
        String phone = trim(request.getParameter("t_phone"));
        String phoneCountryCode = trim(request.getParameter("t_phone_country_code"));
        String area = trim(request.getParameter("t_region"));
        String jpArea = trim(request.getParameter("t_prefecture"));

        if (password.isEmpty() || name.isEmpty() || email.isEmpty()
                || phone.isEmpty() || phoneCountryCode.isEmpty()
                || area.isEmpty() || jpArea.isEmpty()) {

            setResult(request, false, "必須項目をすべて入力してください。");
            return;
        }

        if (password.length() < 8) {
            setResult(request, false, "パスワードは8文字以上で入力してください。");
            return;
        }

        String specialPattern = "[!@#$%^&*...]";

        if (!password.matches(".*" + specialPattern + ".*")) {
            setResult(request, false, "パスワードには特殊文字を含めてください。");
            return;
        }

        phone = phone.replaceAll("[\\s\\-().]", "");

        if (!phone.matches("[0-9]{5,15}")) {
            setResult(request, false, "電話番号を正しく入力してください。");
            return;
        }

        MemberDao dao = MemberDao.getDao();

        // 기존 회원정보 확인
        MemberDto dto = dao.getMember(id);

        if (dto == null) {
            setResult(request, false, "会員情報を確認できません。");
            return;
        }

        // 수정할 회원정보 설정
        dto.setPassword(password);
        dto.setName(name);
        dto.setEmail(email);
        dto.setPhone(phone);
        dto.setPhoneCountryCode(phoneCountryCode);
        dto.setArea(area);
        dto.setJpArea(jpArea);

        // DAO에서 비밀번호 암호화 후 저장
        boolean result = dao.getMemberUpdate(dto);

        if (result) {

            // 세션에 비밀번호를 보관하지 않음
            dto.setPassword(null);

            // 세션에 저장된 회원정보 갱신
            session.setAttribute("sessionName", name);
            session.setAttribute("sessionMember", dto);

            setResult(request, true, "会員情報を変更しました。");

        } else {
            setResult(request, false, "会員情報の変更に失敗しました。");
        }
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }

    private void setResult(HttpServletRequest request, boolean result, String message) {
        request.setAttribute("t_result", result);
        request.setAttribute("t_msg", message);
    }
}