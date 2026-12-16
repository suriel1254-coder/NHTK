package dto;

public class MemberDto {

    private String id;
    private String password;
    private String name;
    private String email;
    private String phone;
    private String phoneCountryCode;
    private String area;
    private String jp_Area;
    private String reg_date;
    private String update_date;
    private String exit_date;

    public MemberDto() {
    }

    // 기존 생성자 유지
    public MemberDto(String id, String password, String name,
                     String email, String phone, String area,
                     String jpArea, String reg_date,
                     String update_date, String exit_date) {
        this.id = id;
        this.password = password;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.area = area;
        this.jp_Area = jpArea;
        this.reg_date = reg_date;
        this.update_date = update_date;
        this.exit_date = exit_date;
    }

    // 국가번호를 포함한 생성자
    public MemberDto(String id, String password, String name,
                     String email, String phone, String phoneCountryCode,
                     String area, String jpArea, String reg_date,
                     String update_date, String exit_date) {
        this.id = id;
        this.password = password;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.phoneCountryCode = phoneCountryCode;
        this.area = area;
        this.jp_Area = jpArea;
        this.reg_date = reg_date;
        this.update_date = update_date;
        this.exit_date = exit_date;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPhoneCountryCode() {
        return phoneCountryCode;
    }

    public void setPhoneCountryCode(String phoneCountryCode) {
        this.phoneCountryCode = phoneCountryCode;
    }

    public String getArea() {
        return area;
    }

    public void setArea(String area) {
        this.area = area;
    }

    public String getJp_Area() {
        return jp_Area;
    }

    public void setJpArea(String jp_Area) {
        this.jp_Area = jp_Area;
    }

    public String getReg_date() {
        return reg_date;
    }

    public void setReg_date(String reg_date) {
        this.reg_date = reg_date;
    }

    public String getUpdate_date() {
        return update_date;
    }

    public void setUpdate_date(String update_date) {
        this.update_date = update_date;
    }

    public String getExit_date() {
        return exit_date;
    }

    public void setExit_date(String exit_date) {
        this.exit_date = exit_date;
    }
}