<%@ page pageEncoding="UTF-8" import="java.util.*,java.io.*,java.nio.charset.StandardCharsets" %>
<%
String[] keys = {"hokkaido","aomori","iwate","miyagi","akita","yamagata","fukushima","ibaraki","tochigi","gunma","saitama","chiba","tokyo","kanagawa","niigata","toyama","ishikawa","fukui","yamanashi","nagano","gifu","shizuoka","aichi","mie","shiga","kyoto","osaka","hyogo","nara","wakayama","tottori","shimane","okayama","hiroshima","yamaguchi","tokushima","kagawa","ehime","kochi","fukuoka","saga","nagasaki","kumamoto","oita","miyazaki","kagoshima","okinawa"};
String[] names = {"北海道","青森県","岩手県","宮城県","秋田県","山形県","福島県","茨城県","栃木県","群馬県","埼玉県","千葉県","東京都","神奈川県","新潟県","富山県","石川県","福井県","山梨県","長野県","岐阜県","静岡県","愛知県","三重県","滋賀県","京都府","大阪府","兵庫県","奈良県","和歌山県","鳥取県","島根県","岡山県","広島県","山口県","徳島県","香川県","愛媛県","高知県","福岡県","佐賀県","長崎県","熊本県","大分県","宮崎県","鹿児島県","沖縄県"};
String key = request.getParameter("region");
if (key == null || key.isEmpty()) key = "tokyo";
int index = Arrays.asList(keys).indexOf(key);
if (index < 0) { key = "tokyo"; index = Arrays.asList(keys).indexOf(key); }
// Determine the regional folder from the prefecture index.
String area;
if (index == 0) area = "hokkaido";
else if (index <= 6) area = "tohoku";
else if (index <= 13) area = "kanto";
else if (index <= 22) area = "chubu";
else if (index <= 29) area = "kinki";
else if (index <= 34) area = "chugoku";
else if (index <= 38) area = "shikoku";
else area = "kyushu";

Properties data = new Properties();
try (InputStream in = application.getResourceAsStream("/WEB-INF/guide_data/" + area + "/" + key + ".properties")) {
    if (in != null) data.load(new InputStreamReader(in, StandardCharsets.UTF_8));
}
data.remove("image");
for (String ext : new String[]{"png", "jpg", "jpeg", "PNG", "JPG", "JPEG"}) {
    String imagePath = "/images/guide/" + area + "/guide_" + key + "." + ext;
    if (application.getResource(imagePath) != null) {
        data.setProperty("image", imagePath);
        break;
    }
}
request.setAttribute("localRegionKey", key);
request.setAttribute("localRegionName", names[index]);
request.setAttribute("localData", data);
%>
