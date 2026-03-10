package controller;

import dao.ProductDAO;
import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Product;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.List;

public class ChatBotServlet extends HttpServlet {

    private ProductDAO productDAO;
    private OrderDAO orderDAO;
    
    // Thay YOUR_API_KEY bang API key that cua ban tu Google AI Studio
    // Lay mien phi tai: https://makersuite.google.com/app/apikey
    private static final String GEMINI_API_KEY = "YOUR_GEMINI_API_KEY";
    private static final String GEMINI_API_URL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=";

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding(StandardCharsets.UTF_8.name());
        resp.setCharacterEncoding(StandardCharsets.UTF_8.name());
        resp.setContentType("application/json;charset=UTF-8");

        String message = req.getParameter("message");
        String reply = buildReply(message == null ? "" : message);

        try (PrintWriter out = resp.getWriter()) {
            String safe = escapeJson(reply);
            out.write("{\"reply\":\"" + safe + "\"}");
        }
    }

    private String buildReply(String raw) {
        String msg = raw.trim().toLowerCase();
        if (msg.isEmpty()) {
            return "Xin chao! Minh la tro ly ao Nong San Viet\n\n" +
                   "Ban co the hoi minh ve:\n" +
                   "- San pham va gia ca\n" +
                   "- Giao hang & thanh toan\n" +
                   "- Don hang & ma giam gia\n" +
                   "- Hoac bat ky cau hoi nao khac!";
        }

        // 1. Uu tien: Tra loi tu du lieu website
        String webDataReply = checkWebData(msg);
        if (webDataReply != null) {
            return webDataReply;
        }

        // 2. Cau hoi ve chinh sach, quy trinh
        String policyReply = checkPolicyQuestions(msg);
        if (policyReply != null) {
            return policyReply;
        }

        // 3. Neu khong match, goi Gemini AI
        return getGeminiResponse(raw);
    }

    private String checkWebData(String msg) {
        try {
            // Cau hoi ve so luong san pham
            if (containsAny(msg, "bao nhieu san pham", "co may san pham", "tong so san pham", "so luong san pham")) {
                int count = productDAO.countProducts();
                return "Hien tai website co " + count + " san pham nong san tuoi ngon dang duoc ban. Ban co the xem tat ca tai muc 'San pham' nhe!";
            }

            // Cau hoi ve san pham cu the
            if (containsAny(msg, "xoai", "mango")) {
                return getProductInfo("xoai");
            }
            if (containsAny(msg, "dua hau", "watermelon")) {
                return getProductInfo("dua hau");
            }
            if (containsAny(msg, "cam", "orange")) {
                return getProductInfo("cam");
            }
            if (containsAny(msg, "chuoi", "banana")) {
                return getProductInfo("chuoi");
            }
            if (containsAny(msg, "buoi", "pomelo")) {
                return getProductInfo("buoi");
            }

            // Cau hoi ve gia san pham
            if (containsAny(msg, "gia", "bao nhieu tien", "gia ca")) {
                List<Product> products = productDAO.getAllProducts();
                if (products != null && !products.isEmpty()) {
                    StringBuilder sb = new StringBuilder("Day la mot so san pham va gia:\n\n");
                    int limit = Math.min(5, products.size());
                    for (int i = 0; i < limit; i++) {
                        Product p = products.get(i);
                        sb.append("- ").append(p.getName()).append(": ")
                          .append(p.getFormattedPricePerKg()).append("\n");
                    }
                    sb.append("\nBan co the xem day du tai trang San pham!");
                    return sb.toString();
                }
            }

            // Cau hoi ve san pham noi bat
            if (containsAny(msg, "noi bat", "ban chay", "de xuat", "goi y")) {
                List<Product> featured = productDAO.getFeaturedProducts();
                if (featured != null && !featured.isEmpty()) {
                    StringBuilder sb = new StringBuilder("San pham noi bat hien nay:\n\n");
                    for (Product p : featured) {
                        sb.append("- ").append(p.getName()).append(" - ")
                          .append(p.getFormattedPricePerKg()).append("\n");
                    }
                    return sb.toString();
                }
            }

            // Cau hoi ve don hang
            if (containsAny(msg, "bao nhieu don", "so don hang", "tong don")) {
                int orderCount = orderDAO.countOrders();
                return "He thong da xu ly " + orderCount + " don hang. Cam on su tin tuong cua khach hang!";
            }

        } catch (Exception e) {
            System.err.println("Error checking web data: " + e.getMessage());
        }

        return null;
    }

    private String getProductInfo(String keyword) {
        try {
            List<Product> products = productDAO.getAllProducts();
            if (products != null) {
                for (Product p : products) {
                    if (p.getName().toLowerCase().contains(keyword)) {
                        return "Thong tin ve " + p.getName() + ":\n\n" +
                               "Gia: " + p.getFormattedPricePerKg() + "\n" +
                               "Ton kho: " + p.getFormattedQuantityKg() + "\n" +
                               "Thu hoach: " + p.getFormattedHarvestDate() + "\n\n" +
                               "Ban co the dat hang ngay tai trang San pham!";
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("Error getting product info: " + e.getMessage());
        }
        return null;
    }

    private String checkPolicyQuestions(String msg) {
        if (containsAny(msg, "giao hang", "ship", "van chuyen", "phi ship")) {
            return "Ve giao hang:\n" +
                   "- Phi ship: 0d cho 150kg dau, sau do +20.000d/10kg\n" +
                   "- Hinh thuc: Giao tan noi hoac nhan tai cua hang\n" +
                   "- Theo doi don hang trong muc 'Don hang cua toi'";
        }

        if (containsAny(msg, "thanh toan", "payment", "tra tien", "cod")) {
            return "Ve thanh toan:\n" +
                   "- COD (Tien mat khi nhan hang)\n" +
                   "- Chuyen khoan ngan hang\n" +
                   "- Vi dien tu: MoMo, ZaloPay\n" +
                   "- The ngan hang";
        }

        if (containsAny(msg, "ma giam", "voucher", "coupon", "giam gia")) {
            return "Ve ma giam gia:\n" +
                   "- Nhap ma o buoc Checkout\n" +
                   "- Ap dung theo % hoac so tien co dinh\n" +
                   "- Co dieu kien don hang toi thieu\n" +
                   "- Kiem tra han su dung va so lan dung";
        }

        if (containsAny(msg, "don hang", "trang thai", "order")) {
            return "Ve don hang:\n" +
                   "- PENDING: Cho xu ly\n" +
                   "- PROCESSING: Dang chuan bi\n" +
                   "- COMPLETED: Hoan tat\n" +
                   "- CANCELLED: Da huy\n\n" +
                   "Xem chi tiet trong 'Don hang cua toi'";
        }

        return null;
    }

    private String getGeminiResponse(String question) {
        if (GEMINI_API_KEY.equals("YOUR_GEMINI_API_KEY")) {
            return "Xin loi, cau hoi nay nam ngoai pham vi du lieu cua website.\n\n" +
                   "De su dung AI tra loi, vui long cau hinh GEMINI_API_KEY trong ChatBotServlet.java\n\n" +
                   "Ban co the lay API key mien phi tai: https://makersuite.google.com/app/apikey";
        }

        try {
            URL url = new URL(GEMINI_API_URL + GEMINI_API_KEY);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setDoOutput(true);

            String prompt = "Ban la tro ly ao cua website Nong San Viet - chuyen ban nong san tuoi song. " +
                          "Hay tra loi cau hoi sau mot cach ngan gon, than thien (khoang 2-3 cau): " + question;

            String jsonInput = "{\"contents\":[{\"parts\":[{\"text\":\"" + 
                             escapeJson(prompt) + "\"}]}]}";

            try (OutputStream os = conn.getOutputStream()) {
                os.write(jsonInput.getBytes(StandardCharsets.UTF_8));
            }

            int responseCode = conn.getResponseCode();
            if (responseCode == 200) {
                try (BufferedReader br = new BufferedReader(
                        new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8))) {
                    StringBuilder response = new StringBuilder();
                    String line;
                    while ((line = br.readLine()) != null) {
                        response.append(line);
                    }
                    
                    String jsonResponse = response.toString();
                    int textStart = jsonResponse.indexOf("\"text\":\"") + 8;
                    int textEnd = jsonResponse.indexOf("\"", textStart);
                    if (textStart > 7 && textEnd > textStart) {
                        String aiReply = jsonResponse.substring(textStart, textEnd);
                        return "AI: " + aiReply;
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("Error calling Gemini API: " + e.getMessage());
        }

        return "Minh chua hieu ro cau hoi cua ban lam. Ban co the hoi ve:\n" +
               "- San pham va gia ca\n" +
               "- Giao hang & thanh toan\n" +
               "- Don hang & ma giam gia\n\n" +
               "Hoac thu dien dat lai cau hoi ngan gon hon nhe!";
    }

    private boolean containsAny(String msg, String... keywords) {
        for (String k : keywords) {
            if (msg.contains(k)) return true;
        }
        return false;
    }

    private String escapeJson(String text) {
        if (text == null) return "";
        return text.replace("\\", "\\\\")
                   .replace("\"", "\\\"")
                   .replace("\n", "\\n")
                   .replace("\r", "\\r")
                   .replace("\t", "\\t");
    }
}
