import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorProfile: Hashable, Sendable, JSON.Coded {
        @Named("phoneNumber")
        public var phoneNumber: String

        public init(phoneNumber: String) {
            self.phoneNumber = phoneNumber
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorProfileTacRequest: Hashable, Sendable, JSON.Coded {
        @Named("multiUse")
        public var multiUse: Bool?
        public var ttl: String?

        public init(multiUse: Bool? = nil, ttl: String? = nil) {
            self.multiUse = multiUse
            self.ttl = ttl
        }
    }
}
