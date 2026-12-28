public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleGovernanceSource: Hashable, Sendable, JSON.Coded {
        @Named("grantId")
        public var grantId: String
        public var type: Okta.RoleGovernanceSource.TypeValue
        @Named("bundleId")
        public var bundleId: String?
        @Named("expirationDate")
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: Okta.RoleGovernanceSource.Links?

        public init(
            grantId: String,
            type: Okta.RoleGovernanceSource.TypeValue,
            bundleId: String? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: Okta.RoleGovernanceSource.Links? = nil
        ) {
            self.grantId = grantId
            self.type = type
            self.bundleId = bundleId
            self.expirationDate = expirationDate
            self.links = links
        }
    }
}

extension Okta.RoleGovernanceSource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM": .custom
            case "ENTITLEMENT-BUNDLE": .entitlementBundle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "CUSTOM"
        case .entitlementBundle: "ENTITLEMENT-BUNDLE"
        case .other(let value): value
        }
    }
}

extension Okta.RoleGovernanceSource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case entitlementBundle
        case other(String)
    }
}

extension Okta.RoleGovernanceSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var resources: Okta.HrefObjectGovernanceResourcesLink?
        public var `self`: Okta.HrefObjectSelfLink?

        public init(resources: Okta.HrefObjectGovernanceResourcesLink? = nil, self _self: Okta.HrefObjectSelfLink? = nil) {
            self.resources = resources
            self.`self` = _self
        }
    }
}
