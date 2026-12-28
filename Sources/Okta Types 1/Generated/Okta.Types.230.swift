import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorPushProfile: Hashable, Sendable, JSON.Coded {
        @Named("credentialId")
        public var credentialId: String?
        @Named("deviceToken")
        public var deviceToken: String?
        @Named("deviceType")
        public var deviceType: String?
        public var name: String?
        public var platform: String?
        public var version: String?

        public init(credentialId: String? = nil, deviceToken: String? = nil, deviceType: String? = nil, name: String? = nil, platform: String? = nil, version: String? = nil) {
            self.credentialId = credentialId
            self.deviceToken = deviceToken
            self.deviceType = deviceType
            self.name = name
            self.platform = platform
            self.version = version
        }
    }
}
