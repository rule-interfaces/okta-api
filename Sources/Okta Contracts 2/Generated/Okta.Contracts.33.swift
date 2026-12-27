public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts2.Api.V1.Brands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func get(brandId: String) async throws(Okta.Failure) -> Okta.BrandDomains
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Domains: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "domains"
    }
}
