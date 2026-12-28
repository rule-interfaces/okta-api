public import Form
public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep {
    public struct WellKnownUrisStep: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
        package let path: String
    }
}

extension Okta.Path.Api.V1.BrandsStep {
    public func wellKnownUris(_ path: String) -> Okta.Path.Api.V1.BrandsStep.WellKnownUrisStep { .init(contract: contract, brandId: brandId, path: path) }
}

extension Okta.Path.Api.V1.BrandsStep.WellKnownUrisStep {
    public func get(expand: Okta.Joined<String>? = nil) async throws(Okta.Failure) -> Okta.WellKnownURIObjectResponse {
        try await self.contract.api.v1.brands.wellKnownUris.get(brandId: self.brandId, path: self.path, OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdPathQuery(expand: expand))
    }
}
