public import Okta_Calls_1

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let apiServiceId: String
        package let secretId: String
    }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep {
    public var lifecycle: Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle { .init(contract: contract, apiServiceId: apiServiceId, secretId: secretId) }
}
