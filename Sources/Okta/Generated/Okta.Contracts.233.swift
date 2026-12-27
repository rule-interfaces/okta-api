public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let apiServiceId: String
        package let secretId: String
    }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle {
    public var activate: Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle.Activate { .init(contract: contract, apiServiceId: apiServiceId, secretId: secretId) }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.APIServiceIntegrationInstanceSecret {
        try await self.contract.integrations.api.v1.apiServices.credentials.secrets.lifecycle.activate(apiServiceId: self.apiServiceId, secretId: self.secretId)
    }
}
