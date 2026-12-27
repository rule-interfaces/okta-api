public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Integrations.Api.V1 {
    public struct ApiServicesStep: Sendable {
        package let contract: OktaContracts.API
        package let apiServiceId: String
    }
}

extension Okta.Path.Integrations.Api.V1 {
    public func apiServices(_ apiServiceId: String) -> Okta.Path.Integrations.Api.V1.ApiServicesStep { .init(contract: contract, apiServiceId: apiServiceId) }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep {
    public func get() async throws(Okta.Failure) -> Okta.APIServiceIntegrationInstance { try await self.contract.integrations.api.v1.apiServices.get(apiServiceId: self.apiServiceId) }

    public func delete() async throws(Okta.Failure) { try await self.contract.integrations.api.v1.apiServices.delete(apiServiceId: self.apiServiceId) }
}
