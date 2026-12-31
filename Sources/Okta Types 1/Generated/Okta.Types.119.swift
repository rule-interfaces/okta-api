import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationAccessibility: Hashable, Sendable, JSON.Coded {
        @Named("errorRedirectUrl")
        public var errorRedirectUrl: String?
        @Named("loginRedirectUrl")
        public var loginRedirectUrl: String?
        @Named("selfService")
        public var selfService: Bool?

        public init(errorRedirectUrl: String? = nil, loginRedirectUrl: String? = nil, selfService: Bool? = nil) {
            self.errorRedirectUrl = errorRedirectUrl
            self.loginRedirectUrl = loginRedirectUrl
            self.selfService = selfService
        }
    }
}
