public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let apiServiceId: String
        package let secretId: String
    }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle {
    public var deactivate: Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle.Deactivate { .init(contract: contract, apiServiceId: apiServiceId, secretId: secretId) }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.APIServiceIntegrationInstanceSecret {
        try await self.contract.integrations.api.v1.apiServices.credentials.secrets.lifecycle.deactivate(apiServiceId: self.apiServiceId, secretId: self.secretId)
    }
}
