package enums;

/**
 * Subscription tiers cho member.
 *
 * Lưu ý: giá trị name() của enum được lưu xuống DB
 * theo dạng chuỗi (FREE/BASIC/PREMIUM) để đồng bộ
 * với cột SubscriptionTier trong bảng Users/Subscriptions.
 */
public enum SubscriptionTier {
    FREE,
    BASIC,   // 499k
    PREMIUM; // 999k

    public static SubscriptionTier fromString(String value) {
        if (value == null || value.isBlank()) {
            return FREE;
        }
        try {
            return SubscriptionTier.valueOf(value.trim().toUpperCase());
        } catch (IllegalArgumentException ex) {
            return FREE;
        }
    }
}

