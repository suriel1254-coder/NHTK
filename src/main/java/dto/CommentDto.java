package dto;

public class CommentDto {

    // 댓글 번호
    private int commentNo;

    // 게시글 번호
    private int postNo;

    // 작성자 아이디
    private String memberId;

    // 댓글 내용
    private String content;

    // 작성일
    private String regDate;

    // 수정일
    private String updateDate;


    // 기본 생성자

    public CommentDto() {

    }


    // Getter, Setter

    public int getCommentNo() {
        return commentNo;
    }

    public void setCommentNo(int commentNo) {
        this.commentNo = commentNo;
    }

    public int getPostNo() {
        return postNo;
    }

    public void setPostNo(int postNo) {
        this.postNo = postNo;
    }

    public String getMemberId() {
        return memberId;
    }

    public void setMemberId(String memberId) {
        this.memberId = memberId;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getRegDate() {
        return regDate;
    }

    public void setRegDate(String regDate) {
        this.regDate = regDate;
    }

    public String getUpdateDate() {
        return updateDate;
    }

    public void setUpdateDate(String updateDate) {
        this.updateDate = updateDate;
    }
}