import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaSignOnPolicyRuleSignonActions: Hashable, Sendable, JSON.Coded {
        public var access: Okta.OktaSignOnPolicyRuleSignonActions.Access?
        @Named("factorLifetime")
        public var factorLifetime: Int64?
        @Named("factorPromptMode")
        public var factorPromptMode: Okta.OktaSignOnPolicyRuleSignonActions.FactorPromptMode?
        @Named("primaryFactor")
        public var primaryFactor: Okta.OktaSignOnPolicyRuleSignonActions.PrimaryFactor?
        @Named("rememberDeviceByDefault")
        public var rememberDeviceByDefault: Bool?
        @Named("requireFactor")
        public var requireFactor: Bool?
        public var session: Okta.OktaSignOnPolicyRuleSignonSessionActions?

        public init(
            access: Okta.OktaSignOnPolicyRuleSignonActions.Access? = nil,
            factorLifetime: Int64? = nil,
            factorPromptMode: Okta.OktaSignOnPolicyRuleSignonActions.FactorPromptMode? = nil,
            primaryFactor: Okta.OktaSignOnPolicyRuleSignonActions.PrimaryFactor? = nil,
            rememberDeviceByDefault: Bool? = nil,
            requireFactor: Bool? = nil,
            session: Okta.OktaSignOnPolicyRuleSignonSessionActions? = nil
        ) {
            self.access = access
            self.factorLifetime = factorLifetime
            self.factorPromptMode = factorPromptMode
            self.primaryFactor = primaryFactor
            self.rememberDeviceByDefault = rememberDeviceByDefault
            self.requireFactor = requireFactor
            self.session = session
        }
    }
}

extension Okta.OktaSignOnPolicyRuleSignonActions.Access {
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

extension Okta.OktaSignOnPolicyRuleSignonActions.FactorPromptMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALWAYS": .always
            case "DEVICE": .device
            case "SESSION": .session
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "ALWAYS"
        case .device: "DEVICE"
        case .session: "SESSION"
        case .other(let value): value
        }
    }
}

extension Okta.OktaSignOnPolicyRuleSignonActions.PrimaryFactor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PASSWORD_IDP": .passwordIdp
            case "PASSWORD_IDP_ANY_FACTOR": .passwordIdpAnyFactor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .passwordIdp: "PASSWORD_IDP"
        case .passwordIdpAnyFactor: "PASSWORD_IDP_ANY_FACTOR"
        case .other(let value): value
        }
    }
}

extension Okta.OktaSignOnPolicyRuleSignonActions {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}

extension Okta.OktaSignOnPolicyRuleSignonActions {
    public enum FactorPromptMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case device
        case session
        case other(String)
    }
}

extension Okta.OktaSignOnPolicyRuleSignonActions {
    public enum PrimaryFactor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passwordIdp
        case passwordIdpAnyFactor
        case other(String)
    }
}
