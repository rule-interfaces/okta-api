import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorEmailProfile: Hashable, Sendable, JSON.Coded {
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorSMSProfile: Hashable, Sendable, JSON.Coded {
        @Named("phoneNumber")
        public var phoneNumber: String?

        public init(phoneNumber: String? = nil) {
            self.phoneNumber = phoneNumber
        }
    }
}
