public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgSetting: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        @Named("companyName")
        public var companyName: String?
        public var country: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endUserSupportHelpURL")
        public var endUserSupportHelpUrl: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("postalCode")
        public var postalCode: String?
        public var state: String?
        public var status: Okta.OrgSetting.Status?
        public var subdomain: String?
        @Named("supportPhoneNumber")
        public var supportPhoneNumber: String?
        public var website: String?
        @Named("_links")
        public var links: Okta.OrgGeneralSettingLinks?

        @inline(never)
        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            companyName: String? = nil,
            country: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endUserSupportHelpUrl: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            phoneNumber: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            status: Okta.OrgSetting.Status? = nil,
            subdomain: String? = nil,
            supportPhoneNumber: String? = nil,
            website: String? = nil,
            links: Okta.OrgGeneralSettingLinks? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.companyName = companyName
            self.country = country
            self.created = created
            self.endUserSupportHelpUrl = endUserSupportHelpUrl
            self.expiresAt = expiresAt
            self.id = id
            self.lastUpdated = lastUpdated
            self.phoneNumber = phoneNumber
            self.postalCode = postalCode
            self.state = state
            self.status = status
            self.subdomain = subdomain
            self.supportPhoneNumber = supportPhoneNumber
            self.website = website
            self.links = links
        }
    }
}

extension Okta.OrgSetting.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.OrgSetting {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
