import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicyRuleApplicationSignOn: Hashable, Sendable, JSON.Coded {
        public var access: Okta.AccessPolicyRuleApplicationSignOn.Access?
        @Named("keepMeSignedIn")
        public var keepMeSignedIn: Okta.KeepMeSignedIn?
        @Named("verificationMethod")
        public var verificationMethod: Okta.VerificationMethod?

        public init(access: Okta.AccessPolicyRuleApplicationSignOn.Access? = nil, keepMeSignedIn: Okta.KeepMeSignedIn? = nil, verificationMethod: Okta.VerificationMethod? = nil) {
            self.access = access
            self.keepMeSignedIn = keepMeSignedIn
            self.verificationMethod = verificationMethod
        }
    }
}

extension Okta.AccessPolicyRuleApplicationSignOn.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "DENY": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .deny: "DENY"
        case .other(let value): value
        }
    }
}

extension Okta.AccessPolicyRuleApplicationSignOn {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}
