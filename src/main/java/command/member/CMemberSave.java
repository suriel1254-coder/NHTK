package command.member;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;
import dao.MemberDao;
import dto.MemberDto;

public class CMemberSave implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        String id = trim(request.getParameter("t_id"));
        String password = trim(request.getParameter("t_password"));
        String name = trim(request.getParameter("t_name"));
        String email = trim(request.getParameter("t_email"));
        String phone = trim(request.getParameter("t_phone"));
        String phoneCountryCode = trim(request.getParameter("t_phone_country_code"));
        String area = trim(request.getParameter("t_region"));
        String jpArea = trim(request.getParameter("t_prefecture"));

        if (isEmpty(id) || isEmpty(password) || isEmpty(name)
                || isEmpty(email) || isEmpty(area) || isEmpty(jpArea)) {
            setResult(request, false, "必須項目をすべて入力してください。");
            return;
        }

        if (id.length() < 5) {
            setResult(request, false, "IDは5文字以上で入力してください。");
            return;
        }

        if (password.length() < 8) {
            setResult(request, false, "パスワードは8文字以上で入力してください。");
            return;
        }

        String specialPattern = "[!@#$%^&*(),.?\":{}|<>_\\-+=\\[\\]/\\\\;'`~]";

        if (!password.matches(".*" + specialPattern + ".*")) {
            setResult(request, false, "パスワードには特殊文字を含めてください。");
            return;
        }

        phone = phone.replaceAll("[\\s\\-().]", "");

        if (!phone.isEmpty() && !phone.matches("[0-9]{5,15}")) {
            setResult(request, false, "電話番号を正しく入力してください。");
            return;
        }

        if (isEmpty(phoneCountryCode)) {
            phoneCountryCode = "+81";
        }

        MemberDao dao = MemberDao.getDao();

        if (dao.getIdCheck(id)) {
            setResult(request, false, "すでに使用されているIDです。");
            return;
        }

        MemberDto dto = new MemberDto();

        dto.setId(id);
        dto.setPassword(password);
        dto.setName(name);
        dto.setEmail(email);
        dto.setPhone(phone);
        dto.setPhoneCountryCode(phoneCountryCode);
        dto.setArea(area);
        dto.setJpArea(jpArea);

        boolean result = dao.getMemberSave(dto);

        if (result) {
            setResult(request, true, "会員登録が完了しました。ログインしてください。");
        } else {
            setResult(request, false, "会員登録に失敗しました。もう一度お試しください。");
        }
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