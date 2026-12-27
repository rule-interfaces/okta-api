import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyPasswordSettingsLockout: Hashable, Sendable, JSON.Coded {
        @Named("autoUnlockMinutes")
        public var autoUnlockMinutes: Int64?
        @Named("maxAttempts")
        public var maxAttempts: Int64?
        @Named("showLockoutFailures")
        public var showLockoutFailures: Bool?
        @Named("userLockoutNotificationChannels")
        public var userLockoutNotificationChannels: [String]?

        public init(autoUnlockMinutes: Int64? = nil, maxAttempts: Int64? = nil, showLockoutFailures: Bool? = nil, userLockoutNotificationChannels: [String]? = nil) {
            self.autoUnlockMinutes = autoUnlockMinutes
            self.maxAttempts = maxAttempts
            self.showLockoutFailures = showLockoutFailures
            self.userLockoutNotificationChannels = userLockoutNotificationChannels
        }
    }
}
