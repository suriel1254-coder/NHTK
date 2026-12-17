package command.community;

import java.sql.SQLException;
import java.util.Arrays;

import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;
import common.CommunityLogin;
import dao.CommunityDao;
import dto.CommunityDto;

public class CommunityUpdate implements CommonExecute {

    @Override
    public void execute(HttpServletRequest request) {

        CommunityDao dao = new CommunityDao();

        // 수정 결과 기본값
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

            // 수정할 게시글 번호
            int postNo = Integer.parseInt(
                    request.getParameter("no"));

            // 기존 게시글 조회
            CommunityDto dto =
                    dao.getCommunityView(postNo);

            if (dto == null) {

                request.setAttribute("t_error",
                        "投稿が見つかりません。");

                return;
            }

            // DB에 저장된 게시글 종류 확인
            String postType = dto.getPostType();

            System.out.println("게시글 종류 : [" + postType + "]");
            System.out.println("관리자 여부 : " + CommunityLogin.isAdmin(request));
            // ====================================
            // 게시글 수정 권한 확인
            // ====================================

            if ("notice".equals(postType)) {

                // 공지사항은 관리자만 수정 가능
                if (!isAdmin) {

                    request.setAttribute("t_error",
                            "管理者のみ編集できます。");

                    return;
                }

            } else if ("review".equals(postType)
                    || "free".equals(postType)) {

                // 일반 게시글은 작성자만 수정 가능
                if (!loginId.equals(dto.getMemberId())) {

                    request.setAttribute("t_error",
                            "編集する権限がありません。");

                    return;
                }

            } else {

                request.setAttribute("t_error",
                        "編集できない投稿です。");

                return;
            }


            // ====================================
            // 공통 입력값 확인
            // ====================================

            String title = getValue(request, "title");

            String content = getValue(request, "content");

            if (title.isEmpty() || content.isEmpty()) {

                request.setAttribute("t_error",
                        "タイトルと本文を入力してください。");

                return;
            }

            if (title.length() > 100
                    || content.length() > 5000) {

                request.setAttribute("t_error",
                        "入力可能な文字数を超えています。");

                return;
            }

            dto.setTitle(title);
            dto.setContent(content);

            int result = 0;


            // ====================================
            // 관리자 공지사항 수정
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

                // 체크박스를 선택하지 않았을 경우 N
                if (!"Y".equals(pinned)) {

                    pinned = "N";
                }

                dto.setVisibility(visibility);
                dto.setPinned(pinned);

                // 공지사항 DB 수정
                result = dao.updateNotice(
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

                // 지역 글자 수 확인
                if (region.length() > 30) {

                    request.setAttribute("t_error",
                            "入力可能な文字数を超えています。");

                    return;
                }

                dto.setCategory(category);
                dto.setRegion(region);


                // ====================================
                // 거주 후기 수정
                // ====================================

                if ("review".equals(postType)) {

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


                    // 거주 후기 DB 수정
                    result = dao.updateReview(dto, loginId);

                }


                // ====================================
                // 자유게시판 수정
                // ====================================

                else if ("free".equals(postType)) {

                    result = dao.updateFree(dto, loginId);
                }
            }


            // ====================================
            // 수정 결과 전달
            // ====================================

            request.setAttribute("t_result", result);

            request.setAttribute("t_postNo", postNo);

            if (result == 1) {

                request.setAttribute("t_msg",
                        "投稿を更新しました。");

            } else {

                request.setAttribute("t_error",
                        "投稿を更新できませんでした。");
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