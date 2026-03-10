package filter;

import enums.FeatureType;
import enums.SubscriptionTier;
import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;
import service.FeatureAccessService;

import java.io.IOException;

/**
 * Filter kiểm soát quyền truy cập các tính năng nâng cao theo gói subscription.
 *
 * Lưu ý: AuthFilter đã xử lý login + role ADMIN/MEMBER.
 * SubscriptionFilter chỉ chạy sau khi đã có authUser trong session.
 */
public class SubscriptionFilter implements Filter {

    private final FeatureAccessService featureAccessService = new FeatureAccessService();

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        String ctx = req.getContextPath();
        String uri = req.getRequestURI();

        // Chỉ áp dụng cho member features (không đụng admin để tránh phá flow hiện tại)
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("authUser") : null;
        if (user == null) {
            chain.doFilter(request, response);
            return;
        }

        SubscriptionTier tier = SubscriptionTier.fromString(user.getSubscriptionTier());

        FeatureType requiredFeature = mapUriToFeature(ctx, uri);
        if (requiredFeature == null) {
            chain.doFilter(request, response);
            return;
        }

        boolean allowed = featureAccessService.canAccess(tier, requiredFeature);
        if (!allowed) {
            // Lưu flash message và điều hướng tới trang nâng cấp gói
            session.setAttribute("MEMBER_FLASH",
                    "Tính năng này chỉ dành cho gói cao hơn. Vui lòng nâng cấp gói để tiếp tục sử dụng.");
            resp.sendRedirect(ctx + "/subscription/plans");
            return;
        }

        chain.doFilter(request, response);
    }

    /**
     * Mapping URL -> FeatureType.
     * Chỉ map các URL nâng cao, để không ảnh hưởng các flow đã hoàn thiện.
     */
    private FeatureType mapUriToFeature(String ctx, String uri) {
        if (uri.startsWith(ctx + "/member/watchlist")) {
            // Watchlist cơ bản (giới hạn số lượng) – BASIC+
            return FeatureType.WATCHLIST_BASIC;
        }
        if (uri.startsWith(ctx + "/member/alerts")) {
            return FeatureType.ALERTS;
        }
        if (uri.startsWith(ctx + "/member/trends")) {
            // Xu hướng cơ bản – BASIC+
            return FeatureType.BASIC_TRENDS;
        }
        if (uri.startsWith(ctx + "/member/reports")) {
            // Báo cáo nâng cao – PREMIUM
            return FeatureType.ADVANCED_REPORTS;
        }
        // Có thể mở rộng thêm sau (API, advanced trends, ...)
        return null;
    }
}

