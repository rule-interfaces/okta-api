public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnRpId: Hashable, Sendable, JSON.Coded {
        public var domain: Okta.WebAuthnRpIdDomain?
        public var enabled: Bool?

        public init(domain: Okta.WebAuthnRpIdDomain? = nil, enabled: Bool? = nil) {
            self.domain = domain
            self.enabled = enabled
        }
    }
}
