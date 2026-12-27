public import Okta_Calls_1
public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.DevicesStep {
    public struct OsAccounts: Sendable {
        package let contract: OktaContracts.API
        package let deviceId: String
    }
}

extension Okta.Path.Api.V1.DevicesStep {
    public var osAccounts: Okta.Path.Api.V1.DevicesStep.OsAccounts { .init(contract: contract, deviceId: deviceId) }
}

extension Okta.Path.Api.V1.DevicesStep.OsAccounts {
    public func list(
        expand: Okta.Joined<OktaContracts3.Api.V1.Devices.OsAccounts.Request.ListQuery.Expand>? = nil
    ) async throws(Okta.Failure) -> [OktaContracts3.Api.V1.Devices.OsAccounts.Reply.List] {
        try await self.contract.api.v1.devices.osAccounts.list(deviceId: self.deviceId, OktaContracts3.Api.V1.Devices.OsAccounts.Request.ListQuery(expand: expand))
    }
}
