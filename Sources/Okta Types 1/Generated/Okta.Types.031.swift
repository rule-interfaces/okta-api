import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevicePostureChecksRemediationSettings: Hashable, Sendable, JSON.Coded {
        public var link: Okta.DevicePostureChecksRemediationSettings.Link?
        public var message: Okta.DevicePostureChecksRemediationSettings.Message?

        public init(link: Okta.DevicePostureChecksRemediationSettings.Link? = nil, message: Okta.DevicePostureChecksRemediationSettings.Message? = nil) {
            self.link = link
            self.message = message
        }
    }
}

extension Okta.DevicePostureChecksRemediationSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        @Named("defaultUrl")
        public var defaultUrl: String?
        @Named("customUrl")
        public var customUrl: String?

        public init(defaultUrl: String? = nil, customUrl: String? = nil) {
            self.defaultUrl = defaultUrl
            self.customUrl = customUrl
        }
    }
}

extension Okta.DevicePostureChecksRemediationSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        @Named("defaultI18nKey")
        public var defaultI18nKey: String?
        @Named("customText")
        public var customText: String?

        public init(defaultI18nKey: String? = nil, customText: String? = nil) {
            self.defaultI18nKey = defaultI18nKey
            self.customText = customText
        }
    }
}
