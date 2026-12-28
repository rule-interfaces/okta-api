public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.DevicesStep {
    public struct Users: Sendable {
        package let contract: OktaContracts.API
        package let deviceId: String
    }
}

extension Okta.Path.Api.V1.DevicesStep {
    public var users: Okta.Path.Api.V1.DevicesStep.Users { .init(contract: contract, deviceId: deviceId) }
}

extension Okta.Path.Api.V1.DevicesStep.Users {
    public func list() async throws(Okta.Failure) -> [Okta.DeviceUser] { try await self.contract.api.v1.devices.users.list(deviceId: self.deviceId) }
}
