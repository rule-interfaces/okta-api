public import JSON
public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep.WellKnownUrisStep {
    public struct Customized: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
        package let path: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.WellKnownUrisStep {
    public var customized: Okta.Path.Api.V1.BrandsStep.WellKnownUrisStep.Customized { .init(contract: contract, brandId: brandId, path: path) }
}

extension Okta.Path.Api.V1.BrandsStep.WellKnownUrisStep.Customized {
    public func get() async throws(Okta.Failure) -> Okta.WellKnownURIObjectResponse { try await self.contract.api.v1.brands.wellKnownUris.customized.get(brandId: self.brandId, path: self.path) }

    public func replace(representation: JSON) async throws(Okta.Failure) -> Okta.WellKnownURIObjectResponse {
        try await self.contract.api.v1.brands.wellKnownUris.customized.replace(
            brandId: self.brandId,
            path: self.path,
            OktaContracts2.Api.V1.Brands.WellKnownUris.Customized.Request.Replace(representation: representation)
        )
    }
}
