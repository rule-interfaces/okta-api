public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdpPolicyRuleActionProvider: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var type: Okta.IdpPolicyRuleActionProvider.TypeValue?

        public init(id: String? = nil, name: String? = nil, type: Okta.IdpPolicyRuleActionProvider.TypeValue? = nil) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Okta.IdpPolicyRuleActionProvider.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "APPLE": .apple
            case "DISCORD": .discord
            case "FACEBOOK": .facebook
            case "GITHUB": .github
            case "GITLAB": .gitlab
            case "GOOGLE": .google
            case "IDV_CLEAR": .idvClear
            case "IDV_INCODE": .idvIncode
            case "IDV_PERSONA": .idvPersona
            case "IDV_STANDARD": .idvStandard
            case "LINKEDIN": .linkedin
            case "LOGINGOV": .logingov
            case "LOGINGOV_SANDBOX": .logingovSandbox
            case "MICROSOFT": .microsoft
            case "OIDC": .oidc
            case "OKTA_INTEGRATION": .oktaIntegration
            case "PAYPAL": .paypal
            case "PAYPAL_SANDBOX": .paypalSandbox
            case "SALESFORCE": .salesforce
            case "SAML2": .saml2
            case "SPOTIFY": .spotify
            case "X509": .x509
            case "XERO": .xero
            case "YAHOO": .yahoo
            case "YAHOOJP": .yahoojp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .apple: "APPLE"
        case .discord: "DISCORD"
        case .facebook: "FACEBOOK"
        case .github: "GITHUB"
        case .gitlab: "GITLAB"
        case .google: "GOOGLE"
        case .idvClear: "IDV_CLEAR"
        case .idvIncode: "IDV_INCODE"
        case .idvPersona: "IDV_PERSONA"
        case .idvStandard: "IDV_STANDARD"
        case .linkedin: "LINKEDIN"
        case .logingov: "LOGINGOV"
        case .logingovSandbox: "LOGINGOV_SANDBOX"
        case .microsoft: "MICROSOFT"
        case .oidc: "OIDC"
        case .oktaIntegration: "OKTA_INTEGRATION"
        case .paypal: "PAYPAL"
        case .paypalSandbox: "PAYPAL_SANDBOX"
        case .salesforce: "SALESFORCE"
        case .saml2: "SAML2"
        case .spotify: "SPOTIFY"
        case .x509: "X509"
        case .xero: "XERO"
        case .yahoo: "YAHOO"
        case .yahoojp: "YAHOOJP"
        case .other(let value): value
        }
    }
}

extension Okta.IdpPolicyRuleActionProvider {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case apple
        case discord
        case facebook
        case github
        case gitlab
        case google
        case idvClear
        case idvIncode
        case idvPersona
        case idvStandard
        case linkedin
        case logingov
        case logingovSandbox
        case microsoft
        case oidc
        case oktaIntegration
        case paypal
        case paypalSandbox
        case salesforce
        case saml2
        case spotify
        case x509
        case xero
        case yahoo
        case yahoojp
        case other(String)
    }
}
