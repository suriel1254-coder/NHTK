<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>投稿管理 | NHTK</title>

    <link rel="stylesheet" href="<c:url value='/css/common_header.css' />">
    <link rel="stylesheet" href="<c:url value='/css/common_footer.css' />">
    <link rel="stylesheet" href="<c:url value='/css/admin_community.css' />">
	<link rel="stylesheet"
      	  href="${pageContext.request.contextPath}/css/community_font.css">
</head>
<body>
    <jsp:include page="/common_header.jsp" />

    <main class="admin-page">
        <%-- 이 페이지에서 사용하는 선 아이콘 --%>
        <svg class="icon-definitions" width="0" height="0"
             aria-hidden="true" focusable="false">
            <defs>
                <symbol id="admin-megaphone" viewBox="0 0 24 24">
                    <path d="M4 9h4l11-5v15L8 14H4a2 2 0 0 1-2-2v-1a2 2 0 0 1 2-2Z"/>
                    <path d="M8 9v5m-3 0 2 6h3l-2-6m14-5v5"/>
                </symbol>

                <symbol id="admin-users" viewBox="0 0 24 24">
                    <circle cx="9" cy="8" r="3"/>
                    <path d="M2 20v-2a6 6 0 0 1 12 0v2M16 5a3 3 0 0 1 0 6m1 3a5 5 0 0 1 5 5v1"/>
                </symbol>

                <symbol id="admin-pencil" viewBox="0 0 24 24">
                    <path d="m14.5 5.5 4 4M3 21l4.8-1 12-12a2.8 2.8 0 0 0-4-4l-12 12L3 21Z"/>
                </symbol>

                <symbol id="admin-info" viewBox="0 0 24 24">
                    <circle cx="12" cy="12" r="9"/>
                    <path d="M12 11v6m0-10v.3"/>
                </symbol>

                <symbol id="admin-plus" viewBox="0 0 24 24">
                    <path d="M12 4v16M4 12h16"/>
                </symbol>
            </defs>
        </svg>

        <p class="breadcrumb">HOME <span>/</span> 管理者 <span>/</span> 投稿管理</p>

        <section class="page-intro" aria-labelledby="admin-title">
            <div class="title-line">
                <h1 id="admin-title">投稿管理</h1>
                <span class="admin-badge">管理者</span>
            </div>
            <p>コミュニティのお知らせと、ユーザー投稿を確認・管理できます。</p>
        </section>

        <nav class="board-tabs" aria-label="管理する投稿">
            <button class="board-tab notice-tab" type="button">
                <svg class="icon" aria-hidden="true"><use href="#admin-megaphone"/></svg>
                お知らせ管理
            </button>
            <button class="board-tab user-tab" type="button">
                <svg class="icon" aria-hidden="true"><use href="#admin-users"/></svg>
                ユーザー投稿管理
            </button>
        </nav>

        <aside class="guide-note">
            <svg class="icon info-icon" aria-hidden="true"><use href="#admin-info"/></svg>
            <div>
                <strong>お知らせ管理について</strong>
                <p>コミュニティに掲載する公式のお知らせを作成・編集・公開できます。</p>
            </div>
        </aside>

        <div class="toolbar">
           <button class="create-button"
			        type="button"
			        onclick="location.href='${pageContext.request.contextPath}/admin/admin_notice_write.jsp'">
                <svg class="icon" aria-hidden="true"><use href="#admin-plus"/></svg>
                お知らせを作成
            </button>
        </div>

        <div class="table-wrap">
            <table aria-label="お知らせ一覧">
                <thead>
                    <tr>
                        <th scope="col">タイトル</th>
                        <th scope="col">掲載日</th>
                        <th scope="col">公開状況</th>
                        <th scope="col">操作</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <th scope="row">コミュニティ利用のご案内</th>
                        <td><time datetime="2025-01-20">2025.01.20</time></td>
                        <td>
                            <select aria-label="コミュニティ利用のご案内の公開状況">
                                <option>公開中</option>
                                <option>非公開</option>
                            </select>
                        </td>
                        <td>
                            <button class="edit-button" type="button">
                                <svg class="icon" aria-hidden="true"><use href="#admin-pencil"/></svg>
                                編集
                            </button>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">年末年始のサポート対応について</th>
                        <td><time datetime="2025-01-15">2025.01.15</time></td>
                        <td>
                            <select aria-label="年末年始のサポート対応についての公開状況">
                                <option>公開中</option>
                                <option>非公開</option>
                            </select>
                        </td>
                        <td>
                            <button class="edit-button" type="button">
                                <svg class="icon" aria-hidden="true"><use href="#admin-pencil"/></svg>
                                編集
                            </button>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </main>

    <jsp:include page="/common_footer.jsp" />
</body>
</html>