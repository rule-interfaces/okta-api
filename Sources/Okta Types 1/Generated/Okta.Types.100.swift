import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserActivationToken: Hashable, Sendable, JSON.Coded {
        @Named("activationToken")
        public var activationToken: String?
        @Named("activationUrl")
        public var activationUrl: String?

        public init(activationToken: String? = nil, activationUrl: String? = nil) {
            self.activationToken = activationToken
            self.activationUrl = activationUrl
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TempPassword2: Hashable, Sendable, JSON.Coded {
        @Named("tempPassword")
        public var tempPassword: String?

        public init(tempPassword: String? = nil) {
            self.tempPassword = tempPassword
        }
    }
}
