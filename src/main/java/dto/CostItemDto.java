package dto;
public class CostItemDto {
    private long itemId;
    private int categoryId;
    private String itemName, itemUnit, apiItemCode;
    public CostItemDto(long itemId, int categoryId, String itemName, String itemUnit, String apiItemCode) {
        this.itemId = itemId;
        this.categoryId = categoryId;
        this.itemName = itemName;
        this.itemUnit = itemUnit;
        this.apiItemCode = apiItemCode;
    }
    public long getItemId() {
        return itemId;
    }
    public int getCategoryId() {
        return categoryId;
    }
    public String getItemName() {
        return itemName;
    }
    public String getItemUnit() {
        return itemUnit;
    }
    public String getApiItemCode() {
        return apiItemCode;
    }
}