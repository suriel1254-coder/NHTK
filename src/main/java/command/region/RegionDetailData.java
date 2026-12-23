package command.region;

import java.util.LinkedHashMap;
import java.util.Map;

public class RegionDetailData {


    // =========================================
    // 도도부현별 주거 및 물가 정보
    //
    // 0 : 평균 집세
    // 1 : 종합 물가지수
    // 2 : 식료품 물가지수
    // 3 : 수도·광열비 물가지수
    // 4 : 부동산 검색용 지역 코드
    //
    // 집세 : 2023년
    // 물가지수 : 2025년
    // =========================================

    public static Map<String, String[]> getPrefectureData() {

        Map<String, String[]> data =
                new LinkedHashMap<>();


        // 홋카이도
        data.put("北海道",
            new String[]{"44800","102.4","102.5","117.8","hokkaido"});


        // 도호쿠
        data.put("青森県",
            new String[]{"40237","97.9","97.1","110.3","aomori"});

        data.put("岩手県",
            new String[]{"43004","100.0","99.3","112.2","iwate"});

        data.put("宮城県",
            new String[]{"51128","100.2","99.6","102.7","miyagi"});

        data.put("秋田県",
            new String[]{"42004","98.6","99.5","106.2","akita"});

        data.put("山形県",
            new String[]{"44996","100.1","101.3","109.7","yamagata"});

        data.put("福島県",
            new String[]{"44039","99.0","99.4","108.4","fukushima"});


        // 관동
        data.put("東京都",
            new String[]{"87118","104.2","102.9","93.7","tokyo"});

        data.put("神奈川県",
            new String[]{"70915","103.3","102.8","99.4","kanagawa"});

        data.put("埼玉県",
            new String[]{"62266","100.2","98.1","98.2","saitama"});

        data.put("千葉県",
            new String[]{"61368","100.5","99.1","100.3","chiba"});

        data.put("茨城県",
            new String[]{"47517","97.5","97.2","107.0","ibaraki"});

        data.put("栃木県",
            new String[]{"46495","97.3","98.2","101.9","tochigi"});

        data.put("群馬県",
            new String[]{"44306","96.2","95.5","103.0","gunma"});


        // 중부
        data.put("新潟県",
            new String[]{"46565","97.8","98.1","102.9","niigata"});

        data.put("富山県",
            new String[]{"45497","98.7","101.0","103.8","toyama"});

        data.put("石川県",
            new String[]{"46321","99.4","102.4","104.9","ishikawa"});

        data.put("福井県",
            new String[]{"45983","99.3","102.2","99.8","fukui"});

        data.put("山梨県",
            new String[]{"45348","97.7","98.0","101.2","yamanashi"});

        data.put("長野県",
            new String[]{"46101","96.9","95.0","104.3","nagano"});


        // 도카이
        data.put("愛知県",
            new String[]{"55175","98.0","97.4","96.4","aichi"});

        data.put("静岡県",
            new String[]{"51514","98.2","97.5","101.1","shizuoka"});

        data.put("岐阜県",
            new String[]{"45691","97.2","97.5","99.1","gifu"});

        data.put("三重県",
            new String[]{"47135","98.1","98.7","100.4","mie"});


        // 긴키
        data.put("大阪府",
            new String[]{"59209","99.9","99.1","90.6","osaka"});

        data.put("京都府",
            new String[]{"57217","101.1","101.1","96.1","kyoto"});

        data.put("兵庫県",
            new String[]{"57838","99.4","99.8","95.5","hyogo"});

        data.put("滋賀県",
            new String[]{"50668","97.7","97.4","95.5","shiga"});

        data.put("奈良県",
            new String[]{"51996","97.8","97.8","95.6","nara"});

        data.put("和歌山県",
            new String[]{"42110","97.7","98.1","96.7","wakayama"});


        // 주고쿠
        data.put("鳥取県",
            new String[]{"42670","99.1","102.2","105.7","tottori"});

        data.put("島根県",
            new String[]{"42569","99.8","102.5","109.5","shimane"});

        data.put("岡山県",
            new String[]{"48267","97.7","101.1","103.7","okayama"});

        data.put("広島県",
            new String[]{"51555","98.8","101.8","101.1","hiroshima"});

        data.put("山口県",
            new String[]{"41922","99.6","102.6","108.1","yamaguchi"});


        // 시코쿠
        data.put("徳島県",
            new String[]{"42808","98.9","101.2","104.6","tokushima"});

        data.put("香川県",
            new String[]{"45269","98.7","100.9","102.8","kagawa"});

        data.put("愛媛県",
            new String[]{"41711","99.2","100.7","106.0","ehime"});

        data.put("高知県",
            new String[]{"42200","99.9","101.4","102.8","kochi"});


        // 규슈
        data.put("福岡県",
            new String[]{"51172","98.5","99.2","100.1","fukuoka"});

        data.put("佐賀県",
            new String[]{"45355","98.5","99.9","106.1","saga"});

        data.put("長崎県",
            new String[]{"43295","99.6","101.5","106.3","nagasaki"});

        data.put("熊本県",
            new String[]{"44524","99.8","103.3","99.0","kumamoto"});

        data.put("大分県",
            new String[]{"41931","97.4","99.0","100.6","oita"});

        data.put("宮崎県",
            new String[]{"41373","98.0","98.6","100.5","miyazaki"});

        data.put("鹿児島県",
            new String[]{"39382","96.4","99.0","97.1","kagoshima"});


        // 오키나와
        data.put("沖縄県",
            new String[]{"49379","100.4","106.6","104.8","okinawa"});


        return data;
    }


    // =========================================
    // 전국 1인 가구 생활비
    //
    // 0 : 항목
    // 1 : 전체 단신 가구
    // 2 : 34세 이하 단신 가구
    // =========================================

    public static String[][] getLivingCost() {

        return new String[][]{

            {"食費",         "44659", "41992"},
            {"住居費",       "21667", "35060"},
            {"水道光熱費",   "13333", "8291"},
            {"家具・日用品", "5945",  "5895"},
            {"衣類・履物",   "4664",  "6013"},
            {"保健医療費",   "8690",  "6735"},
            {"交通・通信費", "19190", "20640"},
            {"教育費",       "34",    "161"},
            {"教養娯楽費",   "20250", "24242"},
            {"その他",       "34611", "28513"}
        };
    }


    // =========================================
    // 지역별 거주지 선택 정보
    //
    // 지역 특성에 따른 확인사항
    // =========================================

    public static String[] getHousingTips(String region) {

        switch (region) {

            case "hokkaido":

                return new String[]{

                    "暖房設備",
                    "暖房の種類や冬季の燃料費を確認しましょう。",

                    "断熱・防寒",
                    "窓の断熱性能や水道管の凍結防止設備を確認しましょう。",

                    "冬の通勤",
                    "積雪時の徒歩経路や除雪の担当範囲を確認しましょう。"
                };


            case "tohoku":

                return new String[]{

                    "冬季の生活費",
                    "暖房設備や過去の冬季光熱費を確認しましょう。",

                    "交通手段",
                    "駅までの距離やバスの運行本数を確認しましょう。",

                    "駐車場",
                    "車を使う場合は駐車料金や除雪条件も確認しましょう。"
                };


            case "kanto":

                return new String[]{

                    "通勤時間",
                    "勤務先までの乗換回数や朝の混雑を確認しましょう。",

                    "家賃と交通費",
                    "郊外の物件では定期券代を含めて比較しましょう。",

                    "住環境",
                    "駅周辺の騒音や夜間の帰宅経路を確認しましょう。"
                };


            case "chubu":

                return new String[]{

                    "地域と気候",
                    "地域ごとの積雪や暖房設備を確認しましょう。",

                    "通勤方法",
                    "鉄道・バス・自動車のどれで通勤できるか確認しましょう。",

                    "生活施設",
                    "スーパーや病院までの移動方法を確認しましょう。"
                };


            case "tokai":

                return new String[]{

                    "勤務地へのアクセス",
                    "勤務先の最寄り駅や送迎バスの有無を確認しましょう。",

                    "駐車場",
                    "駐車場を利用する場合は家賃との合計額を比較しましょう。",

                    "冷房設備",
                    "エアコンの設置状況や交換条件を確認しましょう。"
                };


            case "kansai":

                return new String[]{

                    "鉄道路線",
                    "JR・私鉄・地下鉄の乗換方法を確認しましょう。",

                    "契約費用",
                    "保証金や敷引きなどの契約条件を確認しましょう。",

                    "周辺環境",
                    "商店街や駅周辺の営業時間と騒音を確認しましょう。"
                };


            case "chugoku":

                return new String[]{

                    "通勤経路",
                    "鉄道や路面電車、バスの接続を確認しましょう。",

                    "災害リスク",
                    "住所地のハザードマップと避難場所を確認しましょう。",

                    "生活圏",
                    "徒歩や自転車で利用できる生活施設を確認しましょう。"
                };


            case "shikoku":

                return new String[]{

                    "交通手段",
                    "勤務時間に合う電車やバスがあるか確認しましょう。",

                    "駐輪・駐車場",
                    "自転車や自動車の保管場所と費用を確認しましょう。",

                    "買い物環境",
                    "日用品を購入できる店舗までの距離を確認しましょう。"
                };


            case "kyushu":

                return new String[]{

                    "勤務先との距離",
                    "都市部と郊外で通勤方法や交通費を比較しましょう。",

                    "冷房・換気",
                    "冷房設備や換気、湿気対策を確認しましょう。",

                    "防災",
                    "大雨や台風に備えて地域の避難情報を確認しましょう。"
                };


            case "okinawa":

                return new String[]{

                    "冷房と湿気対策",
                    "エアコンの状態や換気、カビの有無を確認しましょう。",

                    "台風対策",
                    "窓や雨戸、ベランダの安全性を確認しましょう。",

                    "通勤と駐車場",
                    "バス・モノレールの経路や月極駐車場の料金を確認しましょう。"
                };


            default:
                return new String[0];
        }
    }


    // =========================================
    // 지역별 교통카드 및 통근 정보
    //
    // 0 : 적용 도시 및 교통권
    // 1 : 대표 교통카드
    // 2 : 이용 가능한 교통수단
    // 3 : 구매 및 충전
    // 4 : 출퇴근 정기권
    // 5 : 할인 및 이용 특징
    // 6 : 이용 시 주의사항
    // 7 : 첫 번째 공식기관
    // 8 : 첫 번째 URL
    // 9 : 두 번째 공식기관
    // 10 : 두 번째 URL
    // =========================================

    public static String[] getTrafficData(String region) {

        switch (region) {


            case "hokkaido":

                return new String[]{

                    "札幌市・旭川市・函館市など",

                    "Kitaca / SAPICA",

                    "JR北海道の対象路線ではKitaca、"
                    + "札幌市内の地下鉄・市電・対応バスでは"
                    + "SAPICAなどが利用できます。",

                    "JRの対応駅や地下鉄駅などで、"
                    + "利用するカードの販売場所とチャージ方法を確認してください。",

                    "JR通勤にはKitaca定期券、"
                    + "札幌市内の地下鉄や対応バスには"
                    + "SAPICA定期券を検討しましょう。",

                    "記名SAPICA・SAPICA定期券は、"
                    + "紛失時の再発行手続きが可能です。",

                    "札幌・旭川エリアと函館エリアを"
                    + "またいでKitacaを利用することはできません。"
                    + "SAPICAはJRのKitacaエリアでは利用できません。",

                    "JR北海道・Kitaca",

                    "https://www.jrhokkaido.co.jp/faq/qa0060.html",

                    "SAPICA",

                    "https://www.sapica.jp/"
                };


            case "tohoku":

                return new String[]{

                    "仙台市を中心とした交通情報",

                    "Suica / icsca",

                    "仙台市の地下鉄・市バスや"
                    + "対象となるJR線などでICカードを利用できます。",

                    "地下鉄駅の券売機や対象窓口で"
                    + "icscaの購入・チャージ方法を確認してください。",

                    "地下鉄とバスを利用する場合は、"
                    + "icsca定期券の対象区間を確認しましょう。",

                    "icscaのチャージ残額で地下鉄と対象バスを"
                    + "60分以内に乗り継ぐと、"
                    + "条件に応じて乗継ポイントが貯まります。",

                    "Suicaで乗車した場合はicscaのポイント対象外です。"
                    + "仙台以外では各地域の対応路線を確認しましょう。",

                    "仙台市交通局・ICカード",

                    "https://www.kotsu.city.sendai.jp/icsca/icsca_sougo/",

                    "JR東日本・仙台エリア",

                    "https://www.jreast.co.jp/suica/area/sendai/"
                };


            case "kanto":

                return new String[]{

                    "東京都・神奈川県・埼玉県・千葉県など",

                    "Suica / PASMO",

                    "JR、地下鉄、私鉄、対応する路線バスなどで"
                    + "利用できます。",

                    "対応する駅の券売機や窓口で購入・チャージできます。"
                    + "カード型PASMOのデポジットは500円です。",

                    "複数の鉄道会社を利用する場合は、"
                    + "連絡定期券を1枚で購入できるか確認しましょう。",

                    "記名式PASMOは、紛失時に所定の手続きで"
                    + "残額や定期券を引き継いで再発行できます。",

                    "複数のICカードを同時に改札機へ"
                    + "タッチしないよう注意してください。",

                    "PASMO",

                    "https://www.pasmo.co.jp/area/",

                    "JR東日本・Suica",

                    "https://www.jreast.co.jp/suica/"
                };


            case "chubu":

                return new String[]{

                    "新潟・北陸・甲信地域",

                    "Suica / ICOCA / りゅーと",

                    "新潟のJR対象区間ではSuica、"
                    + "北陸の対象路線ではICOCAなどが利用できます。",

                    "新潟交通のりゅーとは対応窓口や"
                    + "チャージ機などで手続きできます。",

                    "新潟交通の路線バス定期券は"
                    + "りゅーとで発行されます。",

                    "鉄道とバスを併用する場合は、"
                    + "定期券を発行できるカードを確認しましょう。",

                    "県や鉄道会社によってICカードの利用可能区間が異なります。"
                    + "利用可能エリアをまたぐ移動には注意してください。",

                    "新潟交通・りゅーと",

                    "https://www.niigata-kotsu.co.jp/~noriai/route-bus/ryuto/contact.html",

                    "JR西日本・ICOCA",

                    "https://www.jr-odekake.net/icoca/area/"
                };


            case "tokai":

                return new String[]{

                    "名古屋市・愛知県を中心とした交通情報",

                    "manaca / TOICA",

                    "名鉄、名古屋市営地下鉄、市バス、"
                    + "JR東海の対象路線などで利用できます。",

                    "manacaは対象駅の券売機や窓口などで購入できます。"
                    + "新規購入時のデポジットは500円です。",

                    "対象となる鉄道定期券とバス定期券を"
                    + "1枚のmanacaにまとめられます。",

                    "manacaには対象交通機関の"
                    + "乗継割引などの独自サービスがあります。",

                    "TOICAやSuicaなどで乗車できる場合でも、"
                    + "manaca独自の割引が適用されるとは限りません。",

                    "manaca",

                    "https://www.manaca.jp/service/",

                    "JR東海・TOICA",

                    "https://toica.jr-central.co.jp/area/"
                };


            case "kansai":

                return new String[]{

                    "大阪・京都・兵庫など",

                    "ICOCA / PiTaPa",

                    "JR西日本、地下鉄、私鉄、"
                    + "対応するバスなどで利用できます。",

                    "ICOCAは対応駅の券売機などで購入できます。"
                    + "PiTaPaは入会手続きが必要です。",

                    "ICOCA定期券やPiTaPaの利用額割引などを"
                    + "通勤日数に合わせて比較しましょう。",

                    "Osaka Metroのマイスタイルは、"
                    + "登録条件に応じて対象利用額に"
                    + "上限が設定されるサービスです。",

                    "PiTaPaは後払い対応エリアと"
                    + "事前チャージが必要なエリアがあります。",

                    "JR西日本・ICOCA",

                    "https://www.jr-odekake.net/icoca/area/",

                    "Osaka Metro・マイスタイル",

                    "https://www.osakametro.co.jp/pitapa/mystyle/"
                };


            case "chugoku":

                return new String[]{

                    "広島・岡山を中心とした交通情報",

                    "ICOCA / MOBIRY DAYS",

                    "JRの対応区間ではICOCA、"
                    + "広島の対象電車・バスでは"
                    + "MOBIRY DAYSなどが利用できます。",

                    "MOBIRY DAYSではスマートフォンの"
                    + "QRコードや専用ICカードを利用できます。",

                    "区間定期券や乗継定期券などを"
                    + "アプリまたはWebサイトから購入・継続できます。",

                    "通勤に利用する事業者、停留所、"
                    + "利用期間に合わせて定期券を選択できます。",

                    "路線や車両によって利用できる"
                    + "決済方法が異なる場合があります。",

                    "MOBIRY DAYS",

                    "https://www.mobirydays.jp/",

                    "定期券の購入方法",

                    "https://www.mobirydays.jp/commute/"
                };


            case "shikoku":

                return new String[]{

                    "高松市を中心とした交通情報",

                    "IruCa / ICOCA",

                    "ことでん電車・バスではIruCa、"
                    + "JR四国の対象駅ではICOCAなどを利用できます。",

                    "IruCa取扱窓口で購入できます。"
                    + "新規購入時のデポジットは500円です。",

                    "通勤・通学に利用する場合は"
                    + "IruCa定期券の取扱窓口を確認しましょう。",

                    "氏名や住所などを登録したカードは、"
                    + "条件に応じて紛失再発行が可能です。",

                    "四国全域で同じカードが利用できるわけではありません。"
                    + "居住地の交通事業者を確認してください。",

                    "ことでん・IruCa",

                    "https://www.kotoden.co.jp/publichtm/kotoden/fare/madoguchi.html",

                    "全国交通系ICカードの利用案内",

                    "https://www.kotoden.co.jp/publichtm/iruca/10cards/index.html"
                };


            case "kyushu":

                return new String[]{

                    "福岡市・JR九州の対応エリア",

                    "SUGOCA / nimoca / はやかけん",

                    "JR九州、福岡市地下鉄、西鉄などの"
                    + "対象交通機関で利用できます。",

                    "SUGOCAの通常の新規発売額は2,000円です。"
                    + "500円がデポジット、1,500円が利用可能残額です。",

                    "福岡市地下鉄では、はやかけん定期券や"
                    + "一般用・学生用のちかパスを利用できます。",

                    "定期券区間外の乗車分は、"
                    + "対応するICカードのチャージ残額から"
                    + "精算できる場合があります。",

                    "SUGOCAは福岡・佐賀・長崎・大分・熊本エリア、"
                    + "鹿児島エリア、宮崎エリアをまたいで利用できません。"
                    + "地域のバスは別途対応カードを確認してください。",

                    "JR九州・SUGOCA",

                    "https://www.jrkyushu.co.jp/sugoca/area/index.html",

                    "福岡市地下鉄・はやかけん",

                    "https://subway.city.fukuoka.lg.jp/hayakaken/what/kind.php"
                };


            case "okinawa":

                return new String[]{

                    "那覇市・沖縄本島の対象路線",

                    "OKICA",

                    "ゆいレールや対応する路線バスなどで"
                    + "利用できる地域交通ICカードです。",

                    "モノレール駅の券売機や"
                    + "対応するバス営業所などで購入・チャージできます。",

                    "バスとモノレールの定期券を"
                    + "1枚のOKICAにまとめることができます。",

                    "バスとモノレールの定期券をまとめる場合は、"
                    + "利用開始日と終了日をそろえる必要があります。",

                    "ゆいレールではSuicaなども利用できますが、"
                    + "路線バスの対応状況は事業者ごとに確認してください。",

                    "沖縄ICカード・OKICA",

                    "https://info.okica.jp/",

                    "OKICA定期券",

                    "https://info.okica.jp/teiki.html"
                };


            default:
                return null;
        }
    }


    // =========================================
    // 기존 지도 이미지의 표시 범위
    // =========================================

    public static String getMapViewBox(String region) {

        switch (region) {

            case "hokkaido":
                return "935 15 484 354";

            case "tohoku":
                return "921 305 262 318";

            case "kanto":
                return "877 550 243 262";

            case "chubu":
                return "639 432 351 249";

            case "tokai":
                return "683 621 303 263";

            case "kansai":
                return "532 574 209 319";

            case "chugoku":
                return "320 562 261 203";

            case "shikoku":
                return "385 735 199 228";

            case "kyushu":
                return "129 655 276 362";

            case "okinawa":
                return "1098 750 271 201";

            default:
                return "0 0 1536 1024";
        }
    }

}