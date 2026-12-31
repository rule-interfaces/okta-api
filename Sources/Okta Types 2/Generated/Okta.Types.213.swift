import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileEnrollmentPolicyRuleAction: Hashable, Sendable, JSON.Coded {
        public var access: Okta.ProfileEnrollmentPolicyRuleAction.Access?
        @Named("activationRequirements")
        public var activationRequirements: Okta.ProfileEnrollmentPolicyRuleActivationRequirement?
        @Named("allowedIdentifiers")
        public var allowedIdentifiers: [String]?
        @Named("enrollAuthenticatorTypes")
        public var enrollAuthenticatorTypes: [String]?
        @Named("preRegistrationInlineHooks")
        public var preRegistrationInlineHooks: [Okta.PreRegistrationInlineHook]?
        @Named("profileAttributes")
        public var profileAttributes: [Okta.ProfileEnrollmentPolicyRuleProfileAttribute]?
        @Named("progressiveProfilingAction")
        public var progressiveProfilingAction: Okta.ProfileEnrollmentPolicyRuleAction.ProgressiveProfilingAction?
        @Named("targetGroupIds")
        public var targetGroupIds: [String]?
        @Named("uiSchemaId")
        public var uiSchemaId: String?
        @Named("unknownUserAction")
        public var unknownUserAction: Okta.ProfileEnrollmentPolicyRuleAction.UnknownUserAction?

        public init(
            access: Okta.ProfileEnrollmentPolicyRuleAction.Access? = nil,
            activationRequirements: Okta.ProfileEnrollmentPolicyRuleActivationRequirement? = nil,
            allowedIdentifiers: [String]? = nil,
            enrollAuthenticatorTypes: [String]? = nil,
            preRegistrationInlineHooks: [Okta.PreRegistrationInlineHook]? = nil,
            profileAttributes: [Okta.ProfileEnrollmentPolicyRuleProfileAttribute]? = nil,
            progressiveProfilingAction: Okta.ProfileEnrollmentPolicyRuleAction.ProgressiveProfilingAction? = nil,
            targetGroupIds: [String]? = nil,
            uiSchemaId: String? = nil,
            unknownUserAction: Okta.ProfileEnrollmentPolicyRuleAction.UnknownUserAction? = nil
        ) {
            self.access = access
            self.activationRequirements = activationRequirements
            self.allowedIdentifiers = allowedIdentifiers
            self.enrollAuthenticatorTypes = enrollAuthenticatorTypes
            self.preRegistrationInlineHooks = preRegistrationInlineHooks
            self.profileAttributes = profileAttributes
            self.progressiveProfilingAction = progressiveProfilingAction
            self.targetGroupIds = targetGroupIds
            self.uiSchemaId = uiSchemaId
            self.unknownUserAction = unknownUserAction
        }
    }
}

extension Okta.ProfileEnrollmentPolicyRuleAction.Access {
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

extension Okta.ProfileEnrollmentPolicyRuleAction.ProgressiveProfilingAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Okta.ProfileEnrollmentPolicyRuleAction.UnknownUserAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DENY": .deny
            case "REGISTER": .register
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "DENY"
        case .register: "REGISTER"
        case .other(let value): value
        }
    }
}

extension Okta.ProfileEnrollmentPolicyRuleAction {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}

extension Okta.ProfileEnrollmentPolicyRuleAction {
    public enum ProgressiveProfilingAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Okta.ProfileEnrollmentPolicyRuleAction {
    public enum UnknownUserAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case register
        case other(String)
    }
}
