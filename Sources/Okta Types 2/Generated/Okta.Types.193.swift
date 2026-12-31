public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorEnrollmentPolicySettings: Hashable, Sendable, JSON.Coded {
        public var authenticators: [Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings]?
        public var type: Okta.AuthenticatorEnrollmentPolicySettings.TypeValue?

        public init(authenticators: [Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings]? = nil, type: Okta.AuthenticatorEnrollmentPolicySettings.TypeValue? = nil) {
            self.authenticators = authenticators
            self.type = type
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicySettings.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHENTICATORS": .authenticators
            case "FACTORS": .factors
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticators: "AUTHENTICATORS"
        case .factors: "FACTORS"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicySettings {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticators
        case factors
        case other(String)
    }
}
