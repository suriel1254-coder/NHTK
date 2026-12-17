package command.community;

import java.sql.SQLException;
import java.util.Arrays;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;
import common.CommunityLogin;
import dao.CommunityDao;
import dto.CommunityDto;

public class CommunityWrite implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        CommunityDao dao = new CommunityDao();

        // 등록 결과 기본값
        request.setAttribute("t_result", 0);

        // 로그인한 회원 아이디
        String loginId = CommunityLogin.getLoginId(request);

        // 로그인 여부 확인
        if (loginId == null || loginId.trim().isEmpty()) {

            request.setAttribute("t_error",
                    "ログインが必要です。");

            return;
        }

        // 관리자 권한 확인
        boolean isAdmin = CommunityLogin.isAdmin(request);

        try {

            // ====================================
            // 공통 입력값 가져오기
            // ====================================

            String postType = getValue(request, "postType");

            String title = getValue(request, "title");

            String content = getValue(request, "content");


            // 게시글 종류 확인
            if (!"review".equals(postType)
                    && !"free".equals(postType)
                    && !"notice".equals(postType)) {

                request.setAttribute("t_error",
                        "正しい投稿の種類を選択してください。");

                return;
            }


            // 공지사항 관리자 권한 확인
            if ("notice".equals(postType) && !isAdmin) {

                request.setAttribute("t_error",
                        "管理者のみお知らせを登録できます。");

                return;
            }


            // 제목 및 본문 필수 입력 확인
            if (title.isEmpty() || content.isEmpty()) {

                request.setAttribute("t_error",
                        "タイトルと本文を入力してください。");

                return;
            }


            // 글자 수 확인
            if (title.length() > 100
                    || content.length() > 5000) {

                request.setAttribute("t_error",
                        "入力可能な文字数を超えています。");

                return;
            }


            // ====================================
            // DTO에 공통 게시글 정보 저장
            // ====================================

            CommunityDto dto = new CommunityDto();

            dto.setPostType(postType);
            dto.setMemberId(loginId);
            dto.setTitle(title);
            dto.setContent(content);

            int result = 0;


            // ====================================
            // 관리자 공지사항 등록
            // ====================================

            if ("notice".equals(postType)) {

                // 공개 여부
                String visibility =
                        getValue(request, "visibility");

                // 상단 고정 여부
                String pinned =
                        getValue(request, "pinned");


                // 공개 설정 확인
                if (!"Y".equals(visibility)
                        && !"N".equals(visibility)) {

                    request.setAttribute("t_error",
                            "公開設定を確認してください。");

                    return;
                }


                // 상단 고정 체크박스 처리
                if (!"Y".equals(pinned)) {

                    pinned = "N";
                }


                // 공지사항 정보 저장
                dto.setVisibility(visibility);
                dto.setPinned(pinned);


                // 공지사항 DB 등록
                result = dao.insertNotice(
                        dto, loginId, isAdmin);

            } else {


                // ====================================
                // 거주 후기 및 자유게시판 공통 정보
                // ====================================

                String category =
                        getValue(request, "category");

                String region =
                        getValue(request, "region");


                // 필수 입력값 확인
                if (category.isEmpty()
                        || region.isEmpty()) {

                    request.setAttribute("t_error",
                            "必須項目を入力してください。");

                    return;
                }


                // 카테고리 확인
                if (!Arrays.asList(
                        "housing", "cost", "job", "study",
                        "working", "admin", "traffic", "health"
                        ).contains(category)) {

                    request.setAttribute("t_error",
                            "カテゴリを確認してください。");

                    return;
                }


                // 지역 확인
                if (!Arrays.asList(
                        "北海道", "東北", "関東",
                        "中部", "東海", "近畿",
                        "中国", "四国", "九州", "沖縄"
                        ).contains(region)) {

                    request.setAttribute("t_error",
                            "地域を確認してください。");

                    return;
                }


                // 카테고리 및 지역 저장
                dto.setCategory(category);
                dto.setRegion(region);


                // ====================================
                // 자유게시판 등록
                // ====================================

                if ("free".equals(postType)) {

                    result = dao.insertFree(dto, loginId);

                }


                // ====================================
                // 거주 후기 등록
                // ====================================

                else if ("review".equals(postType)) {

                    String prefecture =
                            getValue(request, "prefecture");

                    String area =
                            getValue(request, "area");

                    String otherArea =
                            getValue(request, "otherArea");

                    String purpose =
                            getValue(request, "purpose");


                    // 기타 지역 직접 입력 처리
                    if ("other".equals(area)
                            || "その他".equals(area)) {

                        area = otherArea;
                    }


                    // 거주 정보 가져오기
                    int period = Integer.parseInt(
                            request.getParameter("period"));

                    int rent = Integer.parseInt(
                            request.getParameter("rent"));

                    int livingCost = Integer.parseInt(
                            request.getParameter("livingCost"));

                    int rating = Integer.parseInt(
                            request.getParameter("rating"));


                    // 필수 입력값 확인
                    if (prefecture.isEmpty()
                            || area.isEmpty()
                            || purpose.isEmpty()) {

                        request.setAttribute("t_error",
                                "必須項目を入力してください。");

                        return;
                    }


                    // 거주 목적 확인
                    if (!Arrays.asList(
                            "job", "study", "working", "other"
                            ).contains(purpose)) {

                        request.setAttribute("t_error",
                                "居住目的を確認してください。");

                        return;
                    }


                    // 지역 글자 수 확인
                    if (prefecture.length() > 30
                            || area.length() > 50) {

                        request.setAttribute("t_error",
                                "入力可能な文字数を超えています。");

                        return;
                    }


                    // 거주 기간 확인
                    if (period < 1 || period > 99999) {

                        request.setAttribute("t_error",
                                "居住期間を確認してください。");

                        return;
                    }


                    // 월세 및 생활비 확인
                    if (rent < 0 || livingCost < rent) {

                        request.setAttribute("t_error",
                                "家賃と生活費を確認してください。");

                        return;
                    }


                    // 별점 확인
                    if (rating < 1 || rating > 5) {

                        request.setAttribute("t_error",
                                "満足度を選択してください。");

                        return;
                    }


                    // 거주 후기 추가 정보 DTO 저장
                    dto.setPrefecture(prefecture);
                    dto.setArea(area);
                    dto.setPurpose(purpose);
                    dto.setPeriod(period);
                    dto.setRent(rent);
                    dto.setLivingCost(livingCost);
                    dto.setRating(rating);


                    // 거주 후기 DB 등록
                    result = dao.insertReview(dto, loginId);
                }
            }


            // ====================================
            // 등록 결과 전달
            // ====================================

            request.setAttribute("t_result", result);

            if (result == 1) {

                request.setAttribute("t_msg",
                        "投稿が完了しました。");

            } else {

                request.setAttribute("t_error",
                        "投稿を登録できませんでした。");
            }

        } catch (NumberFormatException e) {

            request.setAttribute("t_error",
                    "入力内容を確認してください。");

        } catch (SQLException e) {

            e.printStackTrace();

            request.setAttribute("t_error",
                    "データベースエラーが発生しました。");
        }
    }


    // ====================================
    // 입력값이 null인 경우 빈 문자열 처리
    // ====================================

    private String getValue(
            HttpServletRequest request, String name) {

        String value = request.getParameter(name);

        return value == null ? "" : value.trim();
    }
}