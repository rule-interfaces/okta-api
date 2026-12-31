import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgBillingContactType: Hashable, Sendable, JSON.Coded {
        @Named("contactType")
        public var contactType: Okta.OrgBillingContactType.ContactType?
        @Named("_links")
        public var links: Okta.OrgBillingContactType.Links?

        public init(contactType: Okta.OrgBillingContactType.ContactType? = nil, links: Okta.OrgBillingContactType.Links? = nil) {
            self.contactType = contactType
            self.links = links
        }
    }
}

extension Okta.OrgBillingContactType.ContactType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "TECHNICAL": .technical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .technical: "TECHNICAL"
        case .other(let value): value
        }
    }
}

extension Okta.OrgBillingContactType {
    public enum ContactType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case technical
        case other(String)
    }
}

extension Okta.OrgBillingContactType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var billing: Okta.HrefObject?

        public init(billing: Okta.HrefObject? = nil) {
            self.billing = billing
        }
    }
}
