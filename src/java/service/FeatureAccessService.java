package service;

import enums.FeatureType;
import enums.SubscriptionTier;

/**
 * Kiểm tra quyền truy cập tính năng theo gói subscription.
 *
 * Hiện tại dùng mapping tĩnh (theo ma trận trong PROJECT_ANALYSIS_AND_ROADMAP.md).
 * Sau này có thể nâng cấp thành cấu hình động từ DB (FeatureAccess table).
 */
public class FeatureAccessService {

    /**
     * Kiểm tra một subscription tier có được phép truy cập feature không.
     */
    public boolean canAccess(SubscriptionTier tier, FeatureType feature) {
        if (tier == null) {
            tier = SubscriptionTier.FREE;
        }

        return switch (feature) {
            case PRICE_HISTORY_7D,
                 WATCHLIST_BASIC,
                 ALERTS,
                 BASIC_TRENDS -> tier == SubscriptionTier.BASIC || tier == SubscriptionTier.PREMIUM;

            case PRICE_HISTORY_30D,
                 WATCHLIST_UNLIMITED,
                 ADVANCED_TRENDS,
                 ADVANCED_REPORTS,
                 API_ACCESS -> tier == SubscriptionTier.PREMIUM;
        };
    }
}

