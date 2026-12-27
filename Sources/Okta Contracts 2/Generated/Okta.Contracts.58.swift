public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.Brands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WellKnownUris: WellKnownUris.Interface, Sendable {
        public protocol Interface {
            var customized: OktaContracts2.Api.V1.Brands.WellKnownUris.Customized { get }
            func get(brandId: String, _ query: OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdQuery) async throws(Okta.Failure) -> Okta.WellKnownURIsRoot
            func get(brandId: String, path: String, _ query: OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdPathQuery) async throws(Okta.Failure) -> Okta.WellKnownURIObjectResponse
        }
    }
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.GetBrandIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "well-known-uris"
        HTTP.Query.form(OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdQuery.self)
    }
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.GetBrandIdPath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "well-known-uris"
        \.path
        HTTP.Query.form(OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdPathQuery.self)
    }
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBrandIdQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdQuery.Expand>?

        public init(expand: Okta.Joined<OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdQuery.Expand>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBrandIdPathQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<String>?

        public init(expand: Okta.Joined<String>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdQuery.Expand {
    public var description: String { rawValue }
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case appleAppSiteAssociation = "apple-app-site-association"
        case assetlinksJson = "assetlinks.json"
        case webauthn
    }
}
