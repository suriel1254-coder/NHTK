package dto;

public class CostSimulatorDto {

    private String memberId;

    private long income;
    private long savingGoal;

    private long rent;
    private long food;
    private long utility;
    private long communication;
    private long transport;
    private long daily;
    private long leisure;
    private long etc;

    private String updateDate;

    private long versionNo;


    public CostSimulatorDto() {
    }


    public String getMemberId() {
        return memberId;
    }

    public void setMemberId(String memberId) {
        this.memberId = memberId;
    }


    public long getIncome() {
        return income;
    }

    public void setIncome(long income) {
        this.income = income;
    }


    public long getSavingGoal() {
        return savingGoal;
    }

    public void setSavingGoal(long savingGoal) {
        this.savingGoal = savingGoal;
    }


    public long getRent() {
        return rent;
    }

    public void setRent(long rent) {
        this.rent = rent;
    }


    public long getFood() {
        return food;
    }

    public void setFood(long food) {
        this.food = food;
    }


    public long getUtility() {
        return utility;
    }

    public void setUtility(long utility) {
        this.utility = utility;
    }


    public long getCommunication() {
        return communication;
    }

    public void setCommunication(long communication) {
        this.communication = communication;
    }


    public long getTransport() {
        return transport;
    }

    public void setTransport(long transport) {
        this.transport = transport;
    }


    public long getDaily() {
        return daily;
    }

    public void setDaily(long daily) {
        this.daily = daily;
    }


    public long getLeisure() {
        return leisure;
    }

    public void setLeisure(long leisure) {
        this.leisure = leisure;
    }


    public long getEtc() {
        return etc;
    }

    public void setEtc(long etc) {
        this.etc = etc;
    }


    public String getUpdateDate() {
        return updateDate;
    }

    public void setUpdateDate(String updateDate) {
        this.updateDate = updateDate;
    }


    public long getVersionNo() {
        return versionNo;
    }

    public void setVersionNo(long versionNo) {
        this.versionNo = versionNo;
    }


    // 월간 총 생활비
    public long getTotalCost() {

        return rent
                + food
                + utility
                + communication
                + transport
                + daily
                + leisure
                + etc;
    }


    // 연간 총 생활비
    public long getAnnualCost() {

        return getTotalCost() * 12;
    }


    // 생활비 차감 후 잔액
    public long getBalance() {

        return income - getTotalCost();
    }


    // 저축 목표 차감 후 잔액
    public long getFreeMoney() {

        return getBalance() - savingGoal;
    }

}