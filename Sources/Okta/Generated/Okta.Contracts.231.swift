public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials {
    public struct Secrets: Sendable {
        package let contract: OktaContracts.API
        package let apiServiceId: String
    }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials {
    public var secrets: Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.Secrets { .init(contract: contract, apiServiceId: apiServiceId) }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.Secrets {
    public func list() async throws(Okta.Failure) -> [Okta.APIServiceIntegrationInstanceSecret] {
        try await self.contract.integrations.api.v1.apiServices.credentials.secrets.list(apiServiceId: self.apiServiceId)
    }

    public func create() async throws(Okta.Failure) -> Okta.APIServiceIntegrationInstanceSecret {
        try await self.contract.integrations.api.v1.apiServices.credentials.secrets.create(apiServiceId: self.apiServiceId)
    }
}
