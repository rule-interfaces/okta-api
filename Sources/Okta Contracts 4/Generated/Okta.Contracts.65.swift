public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Org: Org.Interface, Sendable {
        public protocol Interface {
            var captcha: OktaContracts4.Api.V1.Org.Captcha { get }
            var contacts: OktaContracts4.Api.V1.Org.Contacts { get }
            var email: OktaContracts4.Api.V1.Org.Email { get }
            var factors: OktaContracts4.Api.V1.Org.Factors { get }
            var orgSettings: OktaContracts4.Api.V1.Org.OrgSettings { get }
            var preferences: OktaContracts4.Api.V1.Org.Preferences { get }
            var privacy: OktaContracts4.Api.V1.Org.Privacy { get }
            var settings: OktaContracts4.Api.V1.Org.Settings { get }
            func get() async throws(Okta.Failure) -> Okta.OrgSetting
            func create(_ request: OktaContracts4.Api.V1.Org.Request.Create) async throws(Okta.Failure) -> Okta.OrgSetting
            func replace(_ request: OktaContracts4.Api.V1.Org.Request.Replace) async throws(Okta.Failure) -> Okta.OrgSetting
        }
    }
}

extension OktaContracts4.Api.V1.Org: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org"
    }
}

extension OktaContracts4.Api.V1.Org.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org"
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Org.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/org"
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Request.Replace.self)
    }
}

extension OktaContracts4.Api.V1.Org {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Org.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var status: OktaContracts4.Api.V1.Org.Request.Create.Status?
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
            status: OktaContracts4.Api.V1.Org.Request.Create.Status? = nil,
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

extension OktaContracts4.Api.V1.Org.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
        public var status: OktaContracts4.Api.V1.Org.Request.Replace.Status?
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
            status: OktaContracts4.Api.V1.Org.Request.Replace.Status? = nil,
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

extension OktaContracts4.Api.V1.Org.Request.Create.Status {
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

extension OktaContracts4.Api.V1.Org.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts4.Api.V1.Org.Request.Replace.Status {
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

extension OktaContracts4.Api.V1.Org.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
