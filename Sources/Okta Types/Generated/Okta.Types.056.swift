import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProviderPolicy: Hashable, Sendable, JSON.Coded {
        @Named("accountLink")
        public var accountLink: Okta.PolicyAccountLink?
        @Named("maxClockSkew")
        public var maxClockSkew: Int64?
        @Named("trustClaims")
        public var trustClaims: Bool?
        public var provisioning: Okta.Provisioning?
        public var subject: Okta.PolicySubject?

        public init(accountLink: Okta.PolicyAccountLink? = nil, maxClockSkew: Int64? = nil, trustClaims: Bool? = nil, provisioning: Okta.Provisioning? = nil, subject: Okta.PolicySubject? = nil) {
            self.accountLink = accountLink
            self.maxClockSkew = maxClockSkew
            self.trustClaims = trustClaims
            self.provisioning = provisioning
            self.subject = subject
        }
    }
}
