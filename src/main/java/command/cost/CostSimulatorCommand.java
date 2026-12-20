package command.cost;

import java.sql.SQLException;
import java.util.UUID;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import common.CommonExecute;
import dao.CostSimulatorDao;
import dto.CostSimulatorDto;

public class CostSimulatorCommand implements CommonExecute {


    // =====================================
    // 생활비 항목
    // =====================================

    private static final String[][] ITEMS = {

        {"rent", "家賃", "#e89cb3"},

        {"food", "食費", "#efbf72"},

        {"utility", "水道光熱費", "#82bce3"},

        {"communication", "通信費", "#9acb88"},

        {"transport", "交通費", "#b8a1dd"},

        {"daily", "日用品費", "#72c7c1"},

        {"leisure", "娯楽・交際費", "#e7a07b"},

        {"etc", "その他", "#a6b4c9"}
    };


    @Override
    public void execute(HttpServletRequest request) {

        HttpSession session = request.getSession();

        String memberId =
                (String) session.getAttribute("sessionId");

        boolean login =
                memberId != null
                && !memberId.trim().isEmpty();

        String gubun =
                request.getParameter("t_gubun");

        CostSimulatorDao dao =
                CostSimulatorDao.getDao();

        CostSimulatorDto dto =
                new CostSimulatorDto();


        request.setAttribute("simLogin", login);

        request.setAttribute("simItems", ITEMS);


        // =====================================
        // 회원별 요청 토큰
        // =====================================

        String owner = login
                ? "member:" + memberId
                : "guest";

        String token;

        synchronized (session) {

            String previousOwner =
                    (String) session.getAttribute(
                        "simOwner"
                    );

            token = (String) session.getAttribute(
                "simToken"
            );

            if (!owner.equals(previousOwner)
                    || token == null) {

                token = UUID.randomUUID().toString();

                session.setAttribute("simOwner", owner);

                session.setAttribute("simToken", token);
            }
        }

        request.setAttribute("simToken", token);


        try {

            // =====================================
            // 저장 및 수정
            // =====================================

            if ("save".equals(gubun)) {

                String submittedToken =
                        request.getParameter("simToken");

                if (!login) {

                    request.setAttribute(
                        "simError",
                        "保存するにはログインしてください。"
                    );

                } else if (!token.equals(submittedToken)) {

                    request.setAttribute(
                        "simError",
                        "ログイン状態が変更されました。"
                        + "もう一度画面を開いてください。"
                    );

                } else {

                    dto = readForm(request);

                    dto.setMemberId(memberId);

                    boolean result =
                            dao.saveSimulator(dto);

                    if (result) {

                        request.setAttribute(
                            "simMessage",
                            "生活費のシミュレーションを保存しました。"
                        );

                    } else {

                        request.setAttribute(
                            "simError",
                            "保存内容が変更されています。"
                            + "最新の情報を確認してください。"
                        );
                    }
                }
            }


            // =====================================
            // 로그인 회원 기존 데이터 조회
            // =====================================

            if (login) {

                CostSimulatorDto saved =
                        dao.getSimulator(memberId);

                if (saved != null) {

                    dto = saved;

                    request.setAttribute(
                        "simSaved",
                        true
                    );
                }
            }


        } catch (IllegalArgumentException e) {

            request.setAttribute(
                "simError",
                "金額は0以上の整数で入力してください。"
            );

            request.setAttribute("simUnavailable", true);

        } catch (SQLException e) {

            request.getServletContext().log(
                "CostSimulator database error",
                e
            );

            request.setAttribute(
                "simError",
                "データベース処理に失敗しました。"
                + "もう一度お試しください。"
            );

            request.setAttribute("simUnavailable", true);
        }


        request.setAttribute("simDto", dto);
    }


    // =====================================
    // 입력값 DTO 변환
    // =====================================

    private CostSimulatorDto readForm(
            HttpServletRequest request) {

        CostSimulatorDto dto =
                new CostSimulatorDto();

        dto.setIncome(getAmount(request, "income"));

        dto.setSavingGoal(
            getAmount(request, "savingGoal")
        );

        dto.setRent(getAmount(request, "rent"));

        dto.setFood(getAmount(request, "food"));

        dto.setUtility(getAmount(request, "utility"));

        dto.setCommunication(
            getAmount(request, "communication")
        );

        dto.setTransport(
            getAmount(request, "transport")
        );

        dto.setDaily(getAmount(request, "daily"));

        dto.setLeisure(getAmount(request, "leisure"));

        dto.setEtc(getAmount(request, "etc"));

        String version =
                request.getParameter("versionNo");

        if (version == null
                || !version.matches("[0-9]{1,10}")) {

            throw new IllegalArgumentException();
        }

        dto.setVersionNo(Long.parseLong(version));

        return dto;
    }


    // =====================================
    // 금액 유효성 검사
    // =====================================

    private long getAmount(
            HttpServletRequest request,
            String name) {

        String value = request.getParameter(name);

        if (value == null
                || !value.matches("[0-9]{1,9}")) {

            throw new IllegalArgumentException();
        }

        return Long.parseLong(value);
    }
}