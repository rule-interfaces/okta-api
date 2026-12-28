public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.DeviceIntegrationsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let deviceIntegrationId: String
    }
}

extension Okta.Path.Api.V1.DeviceIntegrationsStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.DeviceIntegrationsStep.Lifecycle.Deactivate { .init(contract: contract, deviceIntegrationId: deviceIntegrationId) }
}

extension Okta.Path.Api.V1.DeviceIntegrationsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.DeviceIntegrations {
        try await self.contract.api.v1.deviceIntegrations.lifecycle.deactivate(deviceIntegrationId: self.deviceIntegrationId)
    }
}
