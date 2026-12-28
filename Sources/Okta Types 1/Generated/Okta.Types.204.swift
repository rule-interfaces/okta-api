import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdpPolicyRuleAction: Hashable, Sendable, JSON.Coded {
        public var idp: Okta.IdpPolicyRuleAction.Idp?

        public init(idp: Okta.IdpPolicyRuleAction.Idp? = nil) {
            self.idp = idp
        }
    }
}

extension Okta.IdpPolicyRuleAction.Idp.IdpSelectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DYNAMIC": .dynamic
            case "SPECIFIC": .specific
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamic: "DYNAMIC"
        case .specific: "SPECIFIC"
        case .other(let value): value
        }
    }
}

extension Okta.IdpPolicyRuleAction.Idp {
    public enum IdpSelectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamic
        case specific
        case other(String)
    }
}

extension Okta.IdpPolicyRuleAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Idp: Hashable, Sendable, JSON.Coded {
        public var providers: [Okta.IdpPolicyRuleActionProvider]?
        @Named("idpSelectionType")
        public var idpSelectionType: Okta.IdpPolicyRuleAction.Idp.IdpSelectionType?
        @Named("matchCriteria")
        public var matchCriteria: [Okta.IdpPolicyRuleActionMatchCriteria]?
        @Named("shouldFallBackToOkta")
        public var shouldFallBackToOkta: Bool?

        public init(
            providers: [Okta.IdpPolicyRuleActionProvider]? = nil,
            idpSelectionType: Okta.IdpPolicyRuleAction.Idp.IdpSelectionType? = nil,
            matchCriteria: [Okta.IdpPolicyRuleActionMatchCriteria]? = nil,
            shouldFallBackToOkta: Bool? = nil
        ) {
            self.providers = providers
            self.idpSelectionType = idpSelectionType
            self.matchCriteria = matchCriteria
            self.shouldFallBackToOkta = shouldFallBackToOkta
        }
    }
}
