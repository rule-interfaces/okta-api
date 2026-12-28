public import Okta_Calls_1

extension Okta.Path.Api.V1.DeviceIntegrationsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let deviceIntegrationId: String
    }
}

extension Okta.Path.Api.V1.DeviceIntegrationsStep {
    public var lifecycle: Okta.Path.Api.V1.DeviceIntegrationsStep.Lifecycle { .init(contract: contract, deviceIntegrationId: deviceIntegrationId) }
}
