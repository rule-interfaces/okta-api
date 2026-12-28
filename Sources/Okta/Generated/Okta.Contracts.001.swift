public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.BrandsStep {
    public struct Domains: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep {
    public var domains: Okta.Path.Api.V1.BrandsStep.Domains { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Domains {
    public func get() async throws(Okta.Failure) -> Okta.BrandDomains { try await self.contract.api.v1.brands.domains.get(brandId: self.brandId) }
}
