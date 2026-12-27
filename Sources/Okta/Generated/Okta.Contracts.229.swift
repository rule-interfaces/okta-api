public import Okta_Calls_1

extension Okta.Path.Integrations.Api.V1.ApiServicesStep {
    public struct Credentials: Sendable {
        package let contract: OktaContracts.API
        package let apiServiceId: String
    }
}

extension Okta.Path.Integrations.Api.V1.ApiServicesStep {
    public var credentials: Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials { .init(contract: contract, apiServiceId: apiServiceId) }
}
