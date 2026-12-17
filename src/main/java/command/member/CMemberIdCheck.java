package command.member;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;
import dao.MemberDao;

public class CMemberIdCheck implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        String id = trim(request.getParameter("t_id"));

        // 아이디 입력 여부 확인
        if (id.isEmpty()) {
            request.setAttribute("t_result", false);
            request.setAttribute("t_msg", "IDを入力してください。");
            request.setAttribute("t_code", "EMPTY");
            return;
        }

        // 아이디 길이 확인
        if (id.length() < 5) {
            request.setAttribute("t_result", false);
            request.setAttribute("t_msg", "IDは5文字以上で入力してください。");
            request.setAttribute("t_code", "SHORT");
            return;
        }

        MemberDao dao = MemberDao.getDao();

        // 아이디 중복 확인
        boolean idCheck = dao.getIdCheck(id);

        if (idCheck) {
            request.setAttribute("t_result", false);
            request.setAttribute("t_msg", "このIDはすでに使用されています。");
            request.setAttribute("t_code", "DUPLICATE");
        } else {
            request.setAttribute("t_result", true);
            request.setAttribute("t_msg", "使用可能なIDです。");
            request.setAttribute("t_code", "AVAILABLE");
        }
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }
}