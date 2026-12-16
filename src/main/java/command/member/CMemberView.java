package command.member;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import common.CommonExecute;
import dao.MemberDao;
import dto.MemberDto;

public class CMemberView implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        // 로그인 여부 확인
        if (session == null || session.getAttribute("sessionId") == null) {
            request.setAttribute("t_result", false);
            request.setAttribute("t_msg", "ログインしてください。");
            return;
        }

        String id = (String) session.getAttribute("sessionId");

        MemberDao dao = MemberDao.getDao();

        // 회원정보 조회
        MemberDto dto = dao.getMember(id);

        if (dto == null) {
            request.setAttribute("t_result", false);
            request.setAttribute("t_msg", "会員情報を確認できません。");
            return;
        }

        // 조회한 회원정보 전달
        request.setAttribute("t_dto", dto);
        request.setAttribute("t_result", true);
    }
}