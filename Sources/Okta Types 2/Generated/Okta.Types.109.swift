import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgTechnicalContactType: Hashable, Sendable, JSON.Coded {
        @Named("contactType")
        public var contactType: Okta.OrgTechnicalContactType.ContactType?
        @Named("_links")
        public var links: Okta.OrgTechnicalContactType.Links?

        public init(contactType: Okta.OrgTechnicalContactType.ContactType? = nil, links: Okta.OrgTechnicalContactType.Links? = nil) {
            self.contactType = contactType
            self.links = links
        }
    }
}

extension Okta.OrgTechnicalContactType.ContactType {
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

extension Okta.OrgTechnicalContactType {
    public enum ContactType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case technical
        case other(String)
    }
}

extension Okta.OrgTechnicalContactType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var technical: Okta.HrefObject?

        public init(technical: Okta.HrefObject? = nil) {
            self.technical = technical
        }
    }
}
