package enums;

/**
 * Các nhóm tính năng chính dùng để kiểm soát quyền truy cập
 * theo gói subscription.
 *
 * Lưu ý: mapping chi tiết FREE/BASIC/PREMIUM được
 * cấu hình trong FeatureAccessService.
 */
public enum FeatureType {
    PRICE_HISTORY_7D,
    PRICE_HISTORY_30D,
    WATCHLIST_BASIC,
    WATCHLIST_UNLIMITED,
    ALERTS,
    BASIC_TRENDS,
    ADVANCED_TRENDS,
    ADVANCED_REPORTS,
    API_ACCESS
}

