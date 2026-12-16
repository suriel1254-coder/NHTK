package dto;
import java.math.BigDecimal;
import java.sql.Date;
public class CostPriceDto {
    private int regionId;
    private long itemId;
    private Date surveyMonth, updatedDate;
    private BigDecimal price;
    public CostPriceDto(int regionId, long itemId, Date surveyMonth, BigDecimal price, Date updatedDate) {
        this.regionId = regionId;
        this.itemId = itemId;
        this.surveyMonth = surveyMonth;
        this.price = price;
        this.updatedDate = updatedDate;
    }
    public int getRegionId() {
        return regionId;
    }
    public long getItemId() {
        return itemId;
    }
    public Date getSurveyMonth() {
        return surveyMonth;
    }
    public BigDecimal getPrice() {
        return price;
    }
    public Date getUpdatedDate() {
        return updatedDate;
    }
}