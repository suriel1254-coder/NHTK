package common;

import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import org.json.JSONObject;

public class CostApi {
    private static final String API_URL = "https://api.e-stat.go.jp/rest/3.0/app/json/";
    private static final String APP_ID = System.getenv("ESTAT_APP_ID");
    private static final String STATS_DATA_ID = "0003421913";
    private final HttpClient client = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(15)).build();

    private String encode(String value) {
        return URLEncoder.encode(value, StandardCharsets.UTF_8);
    }

    private JSONObject request(String endpoint, String parameter) throws Exception {
        if (APP_ID == null || APP_ID.trim().isEmpty()) {
            throw new IllegalStateException("API 키가 설정되지 않았습니다.");
        }
        String url = API_URL + endpoint + "?appId=" + encode(APP_ID) + "&statsDataId=" + STATS_DATA_ID + "&lang=J" + parameter;
        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(url)).timeout(Duration.ofSeconds(120)).GET().build();
        HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
        if (response.statusCode() != 200) {
            throw new Exception("HTTP 오류 : " + response.statusCode());
        }
        JSONObject root = new JSONObject(response.body());
        JSONObject result = root.getJSONObject(endpoint.equals("getMetaInfo") ? "GET_META_INFO" : "GET_STATS_DATA");
        JSONObject status = result.getJSONObject("RESULT");
        if (status.getInt("STATUS") != 0) {
            throw new Exception(status.getString("ERROR_MSG"));
        }
        return result;
    }

    public JSONObject getMetaInfo() throws Exception {
        return request("getMetaInfo", "");
    }

    public JSONObject getPriceData(String areaCode, String timeCode, int startPosition) throws Exception {
        return request("getStatsData", "&cdArea=" + encode(areaCode) + "&cdTime=" + encode(timeCode) + "&startPosition=" + startPosition + "&limit=10000&metaGetFlg=N");
    }

    public String getPriceData() throws Exception {
        return request("getStatsData", "&limit=10").toString();
    }
    
    public JSONObject getPriceData(String areaCode, String timeCode, String itemCode, int startPosition) throws Exception {
        return request("getStatsData", "&cdArea=" + encode(areaCode) + "&cdTime=" + encode(timeCode) + "&cdCat02=" + encode(itemCode) + "&startPosition=" + startPosition + "&limit=10000&metaGetFlg=N");
    }
}