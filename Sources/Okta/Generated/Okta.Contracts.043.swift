public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.DevicesStep.Lifecycle {
    public struct Unsuspend: Sendable {
        package let contract: OktaContracts.API
        package let deviceId: String
    }
}

extension Okta.Path.Api.V1.DevicesStep.Lifecycle {
    public var unsuspend: Okta.Path.Api.V1.DevicesStep.Lifecycle.Unsuspend { .init(contract: contract, deviceId: deviceId) }
}

extension Okta.Path.Api.V1.DevicesStep.Lifecycle.Unsuspend {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.devices.lifecycle.unsuspend(deviceId: self.deviceId) }
}
