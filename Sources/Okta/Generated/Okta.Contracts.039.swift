public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.DevicesStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let deviceId: String
    }
}

extension Okta.Path.Api.V1.DevicesStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.DevicesStep.Lifecycle.Activate { .init(contract: contract, deviceId: deviceId) }
}

extension Okta.Path.Api.V1.DevicesStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.devices.lifecycle.activate(deviceId: self.deviceId) }
}
