public import Okta_Calls_1
public import Okta_Types

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials {
    public struct SecretsStep: Sendable {
        package let contract: OktaContracts.API
        package let apiServiceId: String
        package let secretId: String
    }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials {
    public func secrets(_ secretId: String) -> Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep { .init(contract: contract, apiServiceId: apiServiceId, secretId: secretId) }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep {
    public func delete() async throws(Okta.Failure) { try await self.contract.integrations.api.v1.apiServices.credentials.secrets.delete(apiServiceId: self.apiServiceId, secretId: self.secretId) }
}
