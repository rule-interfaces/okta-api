public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep {
    public struct Devices: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var devices: Okta.Path.Api.V1.UsersStep.Devices { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Devices {
    public func list() async throws(Okta.Failure) -> [Okta.UserDevice] { try await self.contract.api.v1.users.devices.list(userId: self.userId) }
}
