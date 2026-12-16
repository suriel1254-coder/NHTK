package command.member;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import common.CommonExecute;
import dao.MemberDao;

public class CMemberExit implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        // 로그인 여부 확인
        if (session == null || session.getAttribute("sessionId") == null) {
            setResult(request, false, "ログインしてください。");
            return;
        }

        String id = (String) session.getAttribute("sessionId");

        MemberDao dao = MemberDao.getDao();

        // 회원 탈퇴 처리
        boolean result = dao.getMemberExit(id);

        if (result) {
            // 탈퇴 성공 시 로그인 세션 종료
            session.invalidate();

            setResult(request, true, "退会手続きが完了しました。");
        } else {
            setResult(request, false, "退会手続きに失敗しました。");
        }
    }

    private void setResult(HttpServletRequest request, boolean result, String message) {
        request.setAttribute("t_result", result);
        request.setAttribute("t_msg", message);
    }
}