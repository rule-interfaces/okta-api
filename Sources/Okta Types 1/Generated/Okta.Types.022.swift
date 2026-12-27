import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerCredentials: Hashable, Sendable, JSON.Coded {
        public var signing: Okta.AuthorizationServerCredentialsSigningConfig?

        public init(signing: Okta.AuthorizationServerCredentialsSigningConfig? = nil) {
            self.signing = signing
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorPage: Hashable, Sendable, JSON.Coded {
        @Named("pageContent")
        public var pageContent: String?
        @Named("contentSecurityPolicySetting")
        public var contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting?

        public init(pageContent: String? = nil, contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil) {
            self.pageContent = pageContent
            self.contentSecurityPolicySetting = contentSecurityPolicySetting
        }
    }
}
