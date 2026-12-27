public import Okta_Calls_1

extension Okta.Path.Api.V1.SecurityEventsProvidersStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let securityEventProviderId: String
    }
}

extension Okta.Path.Api.V1.SecurityEventsProvidersStep {
    public var lifecycle: Okta.Path.Api.V1.SecurityEventsProvidersStep.Lifecycle { .init(contract: contract, securityEventProviderId: securityEventProviderId) }
}
