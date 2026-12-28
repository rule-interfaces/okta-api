import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityClaimSourcingPolicyRuleAction: Hashable, Sendable, JSON.Coded {
        @Named("claimSourcing")
        public var claimSourcing: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing?

        public init(claimSourcing: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing? = nil) {
            self.claimSourcing = claimSourcing
        }
    }
}

extension Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.RedirectType {
    public var description: String { rawValue }
}

extension Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh.RedirectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "FIXED": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .fixed: "FIXED"
        case .other(let value): value
        }
    }
}

extension Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Include: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh {
    public enum RedirectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fixed
        case other(String)
    }
}

extension Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        public var include: [Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh.Filter.Include]?

        public init(include: [Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh.Filter.Include]? = nil) {
            self.include = include
        }
    }
}

extension Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing {
    public enum RedirectType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case idpDiscovery = "IDP_DISCOVERY"
    }
}

extension Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refresh: Hashable, Sendable, JSON.Coded {
        @Named("redirectType")
        public var redirectType: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh.RedirectType
        public var filter: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh.Filter?

        public init(
            redirectType: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh.RedirectType,
            filter: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh.Filter? = nil
        ) {
            self.redirectType = redirectType
            self.filter = filter
        }
    }
}

extension Okta.IdentityClaimSourcingPolicyRuleAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimSourcing: Hashable, Sendable, JSON.Coded {
        @Named("redirectType")
        public let redirectType: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.RedirectType
        public var refresh: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh?

        public init(refresh: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh? = nil) {
            self.refresh = refresh
            self.redirectType = .idpDiscovery
        }

        private init(redirectType: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.RedirectType, refresh: Okta.IdentityClaimSourcingPolicyRuleAction.ClaimSourcing.Refresh?) {
            self.redirectType = redirectType
            self.refresh = refresh
        }
    }
}
