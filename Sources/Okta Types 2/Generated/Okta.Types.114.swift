import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimulatePolicyBody: Hashable, Sendable, JSON.Coded {
        @Named("appInstance")
        public var appInstance: String
        @Named("policyContext")
        public var policyContext: Okta.PolicyContext?
        @Named("policyTypes")
        public var policyTypes: [Okta.SimulatePolicyBody.PolicyTypes]?

        public init(appInstance: String, policyContext: Okta.PolicyContext? = nil, policyTypes: [Okta.SimulatePolicyBody.PolicyTypes]? = nil) {
            self.appInstance = appInstance
            self.policyContext = policyContext
            self.policyTypes = policyTypes
        }
    }
}

extension Okta.SimulatePolicyBody.PolicyTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESS_POLICY": .accessPolicy
            case "MFA_ENROLL": .mfaEnroll
            case "OKTA_SIGN_ON": .oktaSignOn
            case "PROFILE_ENROLLMENT": .profileEnrollment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessPolicy: "ACCESS_POLICY"
        case .mfaEnroll: "MFA_ENROLL"
        case .oktaSignOn: "OKTA_SIGN_ON"
        case .profileEnrollment: "PROFILE_ENROLLMENT"
        case .other(let value): value
        }
    }
}

extension Okta.SimulatePolicyBody {
    public enum PolicyTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessPolicy
        case mfaEnroll
        case oktaSignOn
        case profileEnrollment
        case other(String)
    }
}
