import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProviderPolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        @Named("idpIds")
        public var idpIds: [String]?
        public var provider: Okta.IdentityProviderPolicyRuleCondition.Provider?

        public init(idpIds: [String]? = nil, provider: Okta.IdentityProviderPolicyRuleCondition.Provider? = nil) {
            self.idpIds = idpIds
            self.provider = provider
        }
    }
}

extension Okta.IdentityProviderPolicyRuleCondition.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "OKTA": .okta
            case "SPECIFIC_IDP": .specificIdp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .okta: "OKTA"
        case .specificIdp: "SPECIFIC_IDP"
        case .other(let value): value
        }
    }
}

extension Okta.IdentityProviderPolicyRuleCondition {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case okta
        case specificIdp
        case other(String)
    }
}
