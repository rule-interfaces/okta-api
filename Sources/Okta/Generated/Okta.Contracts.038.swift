public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct DevicesStep: Sendable {
        package let contract: OktaContracts.API
        package let deviceId: String
    }
}

extension Okta.Path.Api.V1 {
    public func devices(_ deviceId: String) -> Okta.Path.Api.V1.DevicesStep { .init(contract: contract, deviceId: deviceId) }
}

extension Okta.Path.Api.V1.DevicesStep {
    public func get() async throws(Okta.Failure) -> Okta.DeviceWithProviders { try await self.contract.api.v1.devices.get(deviceId: self.deviceId) }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.devices.delete(deviceId: self.deviceId) }
}
