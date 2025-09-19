import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import com.google.gson.Gson; // Gson 라이브러리 import

public class skopenapi {

    // 1. JSON 구조에 맞춰 Java 클래스(DTO) 생성
    // 실제 응답은 더 복잡하지만, 필요한 데이터만 간단히 정의
    static class TmapResponse {
        FeatureCollection features;
    }
    static class FeatureCollection {
        Feature[] features;
    }
    static class Feature {
        Properties properties;
    }
    static class Properties {
        int totalDistance;
        int totalTime;
        String description;
    }

    public static void main(String[] args) {
        try {
            // 2. TMAP API 요청
            URL url = new URL("https://apis.openapi.sk.com/tmap/routes");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();

            // 요청 헤더 설정
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setRequestProperty("appKey", "YOUR_APP_KEY"); // 여기에 발급받은 appKey를 넣으세요.
            conn.setDoOutput(true);

            // 요청 본문(Body) 생성
            String jsonPayload = "{"
                    + "\"startX\": \"126.98503809\","
                    + "\"startY\": \"37.56656754\","
                    + "\"endX\": \"127.10331814\","
                    + "\"endY\": \"37.40304907\","
                    + "\"reqCoordType\": \"WGS84GEO\","
                    + "\"resCoordType\": \"EPSG3857\","
                    + "\"searchOption\": \"0\","
                    + "\"trafficInfo\": \"Y\""
                    + "}";

            // 요청 본문 전송
            try (OutputStream os = conn.getOutputStream()) {
                byte[] input = jsonPayload.getBytes("utf-8");
                os.write(input, 0, input.length);
            }

            // 3. 응답 데이터 읽기
            StringBuilder response = new StringBuilder();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream(), "utf-8"))) {
                String responseLine;
                while ((responseLine = br.readLine()) != null) {
                    response.append(responseLine.trim());
                }
            }

            // 4. Gson을 사용해 JSON 파싱
            Gson gson = new Gson();
            TmapResponse tmapResponse = gson.fromJson(response.toString(), TmapResponse.class);

            // 5. 결과 출력
            if (tmapResponse != null && tmapResponse.features != null && tmapResponse.features.features.length > 0) {
                Properties properties = tmapResponse.features.features[0].properties;
                System.out.println("경로 요약: " + properties.description);
                System.out.println("총 거리: " + properties.totalDistance + "m");
                System.out.println("예상 소요 시간: " + properties.totalTime + "초");
            }

            conn.disconnect();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}