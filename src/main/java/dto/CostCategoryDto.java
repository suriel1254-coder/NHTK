package dto;
public class CostCategoryDto {
    private int categoryId;
    private String categoryName;
    public CostCategoryDto(int categoryId, String categoryName) {
        this.categoryId = categoryId;
        this.categoryName = categoryName;
    }
    public int getCategoryId() {
        return categoryId;
    }
    public String getCategoryName() {
        return categoryName;
    }
}