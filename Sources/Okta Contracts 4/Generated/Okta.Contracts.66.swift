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
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts4.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orgs: Orgs.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OktaContracts4.Api.V1.Orgs.Request.Create) async throws(Okta.Failure) -> Okta.ChildOrg
        }
    }
}

extension OktaContracts4.Api.V1.Orgs: HTTP.Interface {}

extension OktaContracts4.Api.V1.Orgs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs"
        HTTP.Body.json(OktaContracts4.Api.V1.Orgs.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Orgs {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Orgs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var admin: Okta.OrgCreationAdmin
        public let edition: OktaContracts4.Api.V1.Orgs.Request.Create.Edition
        public var name: String
        public var subdomain: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var settings: JSON?
        public var status: String?
        public var token: String?
        @Named("tokenType")
        public var tokenType: String?
        public var website: String?
        @Named("_links")
        public var links: JSON?

        public init(
            admin: Okta.OrgCreationAdmin,
            name: String,
            subdomain: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            settings: JSON? = nil,
            status: String? = nil,
            token: String? = nil,
            tokenType: String? = nil,
            website: String? = nil,
            links: JSON? = nil
        ) {
            self.admin = admin
            self.name = name
            self.subdomain = subdomain
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.settings = settings
            self.status = status
            self.token = token
            self.tokenType = tokenType
            self.website = website
            self.links = links
            self.edition = .sku
        }

        private init(
            admin: Okta.OrgCreationAdmin,
            edition: OktaContracts4.Api.V1.Orgs.Request.Create.Edition,
            name: String,
            subdomain: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            id: String?,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            settings: JSON?,
            status: String?,
            token: String?,
            tokenType: String?,
            website: String?,
            links: JSON?
        ) {
            self.admin = admin
            self.edition = edition
            self.name = name
            self.subdomain = subdomain
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.settings = settings
            self.status = status
            self.token = token
            self.tokenType = tokenType
            self.website = website
            self.links = links
        }
    }
}

extension OktaContracts4.Api.V1.Orgs.Request.Create.Edition {
    public var description: String { rawValue }
}

extension OktaContracts4.Api.V1.Orgs.Request.Create {
    public enum Edition: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sku = "SKU"
    }
}
