public import Okta_Calls_1

extension Okta.Path.Api.V1.TelephonyProvidersStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let customTelephonyProviderId: String
    }
}

extension Okta.Path.Api.V1.TelephonyProvidersStep {
    public var lifecycle: Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle { .init(contract: contract, customTelephonyProviderId: customTelephonyProviderId) }
}
