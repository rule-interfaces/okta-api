public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.Brands.WellKnownUris {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customized: Customized.Interface, Sendable {
        public protocol Interface {
            func get(brandId: String, path: String) async throws(Okta.Failure) -> Okta.WellKnownURIObjectResponse
            func replace(brandId: String, path: String, _ request: OktaContracts2.Api.V1.Brands.WellKnownUris.Customized.Request.Replace) async throws(Okta.Failure) -> Okta.WellKnownURIObjectResponse
        }
    }
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.Customized: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.Customized.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "well-known-uris"
        \.path
        "customized"
    }
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.Customized.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/brands"
        \.brandId
        "well-known-uris"
        \.path
        "customized"
        HTTP.Body.json(OktaContracts2.Api.V1.Brands.WellKnownUris.Customized.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.Customized {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.WellKnownUris.Customized.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var representation: JSON

        public init(representation: JSON) {
            self.representation = representation
        }
    }
}
