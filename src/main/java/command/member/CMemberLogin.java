package command.member;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import common.CommonExecute;
import common.PasswordUtil;
import dao.MemberDao;
import dto.MemberDto;

public class CMemberLogin implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        String id = trim(request.getParameter("t_id"));
        String password = request.getParameter("t_password");

        if (isEmpty(id) || isEmpty(password)) {
            setResult(request, false, "IDとパスワードを入力してください。");
            return;
        }

        MemberDao dao = MemberDao.getDao();

        // ID로 회원정보 조회
        MemberDto dto = dao.getMember(id);

        // 회원정보가 없거나 탈퇴한 회원인 경우
        if (dto == null) {
            setResult(request, false, "IDまたはパスワードが正しくありません。");
            return;
        }

        // 암호화된 비밀번호와 입력한 비밀번호 비교
        if (!PasswordUtil.checkPassword(password, dto.getPassword())) {
            setResult(request, false, "IDまたはパスワードが正しくありません。");
            return;
        }

        // 로그인 성공 시 세션에 회원정보 저장
        HttpSession session = request.getSession();

        session.setAttribute("sessionId", dto.getId());
        session.setAttribute("sessionName", dto.getName());

        // 세션에는 비밀번호 해시를 보관하지 않음
        dto.setPassword(null);

        session.setAttribute("sessionMember", dto);

        setResult(request, true, "ログインしました。");
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }

    private void setResult(HttpServletRequest request, boolean result, String message) {
        request.setAttribute("t_result", result);
        request.setAttribute("t_msg", message);
    }
}