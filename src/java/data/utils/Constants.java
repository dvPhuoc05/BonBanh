/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.utils;

public class Constants {
    public static final String DB_URL = buildDbUrl();
    public static final String USER = getEnv("DB_USER", getEnv("MYSQLUSER", "root"));
    public static final String PASS = getEnv("DB_PASS", getEnv("MYSQLPASSWORD", ""));

    private static String buildDbUrl() {
        String url = System.getenv("DB_URL");
        if (url != null && !url.isBlank()) {
            return url.trim();
        }
        String host = getEnv("DB_HOST", getEnv("MYSQLHOST", "localhost"));
        String port = getEnv("DB_PORT", getEnv("MYSQLPORT", "3306"));
        String dbName = getEnv("DB_NAME", getEnv("MYSQLDATABASE", "bonbanh"));
        return "jdbc:mysql://" + host + ":" + port + "/" + dbName
                + "?useSSL=false&allowPublicKeyRetrieval=true&characterEncoding=UTF-8";
    }

    private static String getEnv(String key, String defaultValue) {
        String val = System.getenv(key);
        return (val != null && !val.isEmpty()) ? val : defaultValue;
    }
}
