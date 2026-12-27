import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitAdminNotifications: Hashable, Sendable, JSON.Coded {
        @Named("notificationsEnabled")
        public var notificationsEnabled: Bool

        public init(notificationsEnabled: Bool) {
            self.notificationsEnabled = notificationsEnabled
        }
    }
}
