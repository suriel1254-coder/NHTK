package dto;
public class CostRegionDto {
    private int regionId;
    private String regionName, prefectureName, apiAreaCode;
    public CostRegionDto(int regionId, String regionName, String prefectureName, String apiAreaCode) {
        this.regionId = regionId;
        this.regionName = regionName;
        this.prefectureName = prefectureName;
        this.apiAreaCode = apiAreaCode;
    }
    public int getRegionId() {
        return regionId;
    }
    public String getRegionName() {
        return regionName;
    }
    public String getPrefectureName() {
        return prefectureName;
    }
    public String getApiAreaCode() {
        return apiAreaCode;
    }
}