package util;

import java.util.List;
import java.util.Map;

public class JsonUtil {
    
    public static String toJson(Object obj) {
        if (obj == null) {
            return "null";
        }
        
        // Xử lý Date/Time/Timestamp trước String
        if (obj instanceof java.sql.Date) {
            return "\"" + obj.toString() + "\"";
        }
        if (obj instanceof java.sql.Time) {
            return "\"" + obj.toString() + "\"";
        }
        if (obj instanceof java.sql.Timestamp) {
            return "\"" + obj.toString() + "\"";
        }
        if (obj instanceof java.util.Date) {
            return "\"" + new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format((java.util.Date) obj) + "\"";
        }
        
        // Xử lý BigDecimal
        if (obj instanceof java.math.BigDecimal) {
            return obj.toString();
        }
        
        if (obj instanceof String) {
            return "\"" + escapeJson((String) obj) + "\"";
        }
        
        if (obj instanceof Number || obj instanceof Boolean) {
            return obj.toString();
        }
        
        if (obj instanceof List) {
            return listToJson((List<?>) obj);
        }
        
        if (obj instanceof Map) {
            return mapToJson((Map<?, ?>) obj);
        }
        
        // For custom objects, use reflection or toString
        return objectToJson(obj);
    }
    
    private static String listToJson(List<?> list) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < list.size(); i++) {
            if (i > 0) sb.append(",");
            sb.append(toJson(list.get(i)));
        }
        sb.append("]");
        return sb.toString();
    }
    
    private static String mapToJson(Map<?, ?> map) {
        StringBuilder sb = new StringBuilder("{");
        boolean first = true;
        for (Map.Entry<?, ?> entry : map.entrySet()) {
            if (!first) sb.append(",");
            sb.append("\"").append(entry.getKey()).append("\":");
            sb.append(toJson(entry.getValue()));
            first = false;
        }
        sb.append("}");
        return sb.toString();
    }
    
    private static String objectToJson(Object obj) {
        // Simple reflection-based JSON conversion
        StringBuilder sb = new StringBuilder("{");
        java.lang.reflect.Field[] fields = obj.getClass().getDeclaredFields();
        boolean first = true;
        for (java.lang.reflect.Field field : fields) {
            try {
                field.setAccessible(true);
                Object value = field.get(obj);
                if (!first) sb.append(",");
                sb.append("\"").append(field.getName()).append("\":");
                if (value == null) {
                    sb.append("null");
                } else {
                    sb.append(toJson(value));
                }
                first = false;
            } catch (Exception e) {
                // Skip field if there's an error accessing it
                System.err.println("Error serializing field " + field.getName() + ": " + e.getMessage());
            }
        }
        sb.append("}");
        return sb.toString();
    }
    
    private static String escapeJson(String str) {
        if (str == null) return "";
        return str.replace("\\", "\\\\")
                  .replace("\"", "\\\"")
                  .replace("\n", "\\n")
                  .replace("\r", "\\r")
                  .replace("\t", "\\t");
    }
}

