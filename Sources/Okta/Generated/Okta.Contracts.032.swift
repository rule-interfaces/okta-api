public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct DeviceIntegrationsStep: Sendable {
        package let contract: OktaContracts.API
        package let deviceIntegrationId: String
    }
}

extension Okta.Path.Api.V1 {
    public func deviceIntegrations(_ deviceIntegrationId: String) -> Okta.Path.Api.V1.DeviceIntegrationsStep { .init(contract: contract, deviceIntegrationId: deviceIntegrationId) }
}

extension Okta.Path.Api.V1.DeviceIntegrationsStep {
    public func get() async throws(Okta.Failure) -> Okta.DeviceIntegrations { try await self.contract.api.v1.deviceIntegrations.get(deviceIntegrationId: self.deviceIntegrationId) }
}
