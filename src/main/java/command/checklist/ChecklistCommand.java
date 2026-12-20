package command.checklist;

import java.sql.SQLException;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import common.CommonExecute;
import dao.ChecklistDao;

public class ChecklistCommand implements CommonExecute {


    // =====================================
    // 1. 체크리스트 기본 데이터
    // =====================================

    private static final String[][] DATA = {

        {
            "passport",
            "旅券・ビザ",
            "パスポート・ビザ",
            "pink",

            "パスポートの有効期限を確認する",
            "渡航目的に合ったビザを確認する",
            "必要に応じて在留資格認定証明書を準備する",
            "重要書類のコピーを保存する",

            "就労・留学など、渡航目的に応じた必要書類を"
            + "日本大使館や領事館で確認しましょう。"
        },

        {
            "flight",
            "航空券",
            "航空券・荷物",
            "yellow",

            "航空券を予約する",
            "出発日時と空港を確認する",
            "手荷物の重量制限を確認する",
            "日本への持込制限品を確認する",

            "航空会社の手荷物規定や食品・医薬品などの"
            + "持込条件を確認しましょう。"
        },

        {
            "house",
            "住まい",
            "住まい・初期費用",
            "blue",

            "入国後の宿泊先を確保する",
            "入居日と鍵の受取方法を確認する",
            "家賃や契約時の初期費用を準備する",
            "日本円と決済手段を準備する",

            "入居先の住所や連絡先、空港からの移動方法を"
            + "事前に確認しましょう。"
        },

        {
            "document",
            "出国準備",
            "通信・必要書類",
            "green",

            "韓国の携帯電話契約を確認する",
            "日本で使えるSIMを準備する",
            "勤務先や学校への提出書類を準備する",
            "緊急連絡先を整理する",

            "海外での本人認証や銀行サービスの利用方法も"
            + "出国前に確認しておきましょう。"
        },

        {
            "arrival",
            "日本入国",
            "入国・在留カード",
            "purple",

            "入国審査に必要な書類を提示する",
            "税関申告の手続きを行う",
            "在留カードの交付状況を確認する",
            "在留資格と在留期間を確認する",

            "在留カードが後日交付となる場合は、"
            + "パスポートの記載を確認しましょう。"
        },

        {
            "address",
            "住所登録",
            "転入届・住所登録",
            "blue",

            "市区町村役所の場所を確認する",
            "住所登録に必要な書類を準備する",
            "対象者は住居地の届出を行う",
            "マイナンバーの通知方法を確認する",

            "新しく中長期在留者となった方は、"
            + "住居地を定めた日から14日以内に"
            + "市区町村の窓口で届出を行いましょう。"
        },

        {
            "insurance",
            "保険・年金",
            "健康保険・年金",
            "pink",

            "勤務先の社会保険加入状況を確認する",
            "国民健康保険の加入対象か確認する",
            "年金の加入区分を確認する",
            "保険料の支払方法を確認する",

            "勤務先の健康保険や厚生年金への加入状況により、"
            + "必要な手続きが異なります。"
        },

        {
            "life",
            "生活準備",
            "銀行・生活の準備",
            "yellow",

            "銀行口座の開設条件を確認する",
            "日本の携帯電話を契約する",
            "電気・ガス・水道の利用を開始する",
            "ごみ出しルールと避難場所を確認する",

            "銀行や携帯電話会社によって必要書類が異なります。"
            + "生活に必要なサービスを整えましょう。"
        }
    };


    // =====================================
    // 2. 메인 실행
    // =====================================

    @Override
    public void execute(HttpServletRequest request) {

        HttpSession session = request.getSession();

        ChecklistDao dao = ChecklistDao.getDao();

        String gubun =
                request.getParameter("t_gubun");

        String memberId =
                (String) session.getAttribute("sessionId");

        boolean login =
                memberId != null
                && !memberId.trim().isEmpty();

        request.setAttribute("checkLogin", login);

        Set<String> checked =
                new LinkedHashSet<String>();


        // =====================================
        // 3. 현재 사용자 확인용 토큰
        // =====================================

        String owner = login
                ? "member:" + memberId
                : "guest";

        String submittedToken =
                request.getParameter("checkToken");

        String token;

        synchronized (session) {

            String previousOwner =
                    (String) session.getAttribute(
                        "checkOwner"
                    );

            token = (String) session.getAttribute(
                "checkToken"
            );

            if (!owner.equals(previousOwner)
                    || token == null) {

                token = UUID.randomUUID().toString();

                session.setAttribute(
                    "checkOwner",
                    owner
                );

                session.setAttribute(
                    "checkToken",
                    token
                );
            }
        }

        request.setAttribute("checkToken", token);


        boolean save = "save".equals(gubun);

        boolean reset = "reset".equals(gubun);

        boolean validToken =
                token.equals(submittedToken);


        try {

            // =====================================
            // 4. 체크리스트 저장
            // =====================================

            if (save && validToken) {

                checked = getSelectedItems(request);

                String data = String.join(",", checked);

                if (login) {

                    boolean result =
                            dao.saveChecklist(
                                memberId,
                                data
                            );

                    if (!result) {
                        throw new SQLException(
                            "회원 체크리스트 저장 실패"
                        );
                    }

                    request.setAttribute(
                        "checkMessage",
                        "チェック内容をアカウントに保存しました。"
                    );

                } else {

                    session.setAttribute(
                        "nhtkGuestChecklist",
                        data
                    );

                    request.setAttribute(
                        "checkMessage",
                        "チェック内容を一時保存しました。"
                    );
                }


            // =====================================
            // 5. 체크리스트 초기화
            // =====================================

            } else if (reset && validToken) {

                if (login) {

                    boolean result =
                            dao.resetChecklist(memberId);

                    if (!result) {
                        throw new SQLException(
                            "회원 체크리스트 초기화 실패"
                        );
                    }

                } else {

                    session.removeAttribute(
                        "nhtkGuestChecklist"
                    );
                }

                checked.clear();

                request.setAttribute(
                    "checkMessage",
                    "チェック内容をリセットしました。"
                );


            // =====================================
            // 6. 기존 체크리스트 불러오기
            // =====================================

            } else {

                if ((save || reset) && !validToken) {

                    request.setAttribute(
                        "checkMessage",
                        "ログイン状態が変更されたため、"
                        + "保存せずに最新の情報を表示しました。"
                    );
                }

                String data;

                if (login) {

                    data = dao.getChecklist(memberId);

                } else {

                    data = (String) session.getAttribute(
                        "nhtkGuestChecklist"
                    );
                }

                checked = parseChecklist(data);
            }


        } catch (SQLException e) {

            request.getServletContext().log(
                "Checklist database error",
                e
            );

            request.setAttribute(
                "checkError",
                "データの読み込みまたは保存に失敗しました。"
                + "しばらくしてから再度お試しください。"
            );

            request.setAttribute(
                "checkUnavailable",
                true
            );
        }


        // =====================================
        // 7. 화면 데이터 생성
        // =====================================

        createChecklist(request, checked);
    }


    // =====================================
    // 8. 선택된 체크박스 수집
    // =====================================

    private Set<String> getSelectedItems(
            HttpServletRequest request) {

        Set<String> selected =
                new LinkedHashSet<String>();

        for (String[] row : DATA) {

            for (int i = 1; i <= 4; i++) {

                String key = row[0] + "_" + i;

                if ("Y".equals(
                        request.getParameter(key))) {

                    selected.add(key);
                }
            }
        }

        return selected;
    }


    // =====================================
    // 9. 저장 문자열을 체크 항목으로 변환
    // =====================================

    private Set<String> parseChecklist(String data) {

        Set<String> result =
                new LinkedHashSet<String>();

        if (data == null || data.trim().isEmpty()) {

            return result;
        }

        Set<String> saved =
                new HashSet<String>(
                    Arrays.asList(data.split(","))
                );

        for (String[] row : DATA) {

            for (int i = 1; i <= 4; i++) {

                String key = row[0] + "_" + i;

                if (saved.contains(key)) {

                    result.add(key);
                }
            }
        }

        return result;
    }


    // =====================================
    // 10. 체크리스트 및 진행률 생성
    // =====================================

    private void createChecklist(
            HttpServletRequest request,
            Set<String> checked) {

        List<Map<String, Object>> beforeList =
                new ArrayList<Map<String, Object>>();

        List<Map<String, Object>> afterList =
                new ArrayList<Map<String, Object>>();

        List<Map<String, Object>> allList =
                new ArrayList<Map<String, Object>>();

        int beforeCount = 0;

        int afterCount = 0;


        for (int i = 0; i < DATA.length; i++) {

            String[] row = DATA[i];

            Map<String, Object> category =
                    new HashMap<String, Object>();

            category.put("id", row[0]);

            category.put("shortTitle", row[1]);

            category.put("title", row[2]);

            category.put("color", row[3]);

            category.put("number", i + 1);

            category.put("description", row[8]);


            List<Map<String, Object>> items =
                    new ArrayList<Map<String, Object>>();

            int categoryCount = 0;


            for (int j = 1; j <= 4; j++) {

                String key = row[0] + "_" + j;

                boolean complete =
                        checked.contains(key);

                Map<String, Object> item =
                        new HashMap<String, Object>();

                item.put("key", key);

                item.put("text", row[j + 3]);

                item.put("complete", complete);

                if (complete) {

                    categoryCount++;

                    if (i < 4) {

                        beforeCount++;

                    } else {

                        afterCount++;
                    }
                }

                items.add(item);
            }


            category.put("items", items);

            category.put(
                "completeCount",
                categoryCount
            );

            category.put(
                "complete",
                categoryCount == 4
            );


            if (i < 4) {

                beforeList.add(category);

            } else {

                afterList.add(category);
            }

            allList.add(category);
        }


        int totalCount = DATA.length * 4;

        int completeCount =
                beforeCount + afterCount;

        int progress = Math.round(
            completeCount * 100.0f / totalCount
        );


        request.setAttribute("beforeList", beforeList);

        request.setAttribute("afterList", afterList);

        request.setAttribute("allList", allList);

        request.setAttribute("beforeCount", beforeCount);

        request.setAttribute("afterCount", afterCount);

        request.setAttribute("totalCount", totalCount);

        request.setAttribute("completeCount", completeCount);

        request.setAttribute("progress", progress);
    }
}