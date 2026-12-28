public import Okta_Calls_1
public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.DevicesStep {
    public struct OsAccountsStep: Sendable {
        package let contract: OktaContracts.API
        package let deviceId: String
        package let osAccountId: String
    }
}

extension Okta.Path.Api.V1.DevicesStep {
    public func osAccounts(_ osAccountId: String) -> Okta.Path.Api.V1.DevicesStep.OsAccountsStep { .init(contract: contract, deviceId: deviceId, osAccountId: osAccountId) }
}

extension Okta.Path.Api.V1.DevicesStep.OsAccountsStep {
    public func get(expand: Okta.Joined<OktaContracts3.Api.V1.Devices.OsAccounts.Request.GetQuery.Expand>? = nil) async throws(Okta.Failure) -> OktaContracts3.Api.V1.Devices.OsAccounts.Reply.Get {
        try await self.contract.api.v1.devices.osAccounts.get(deviceId: self.deviceId, osAccountId: self.osAccountId, OktaContracts3.Api.V1.Devices.OsAccounts.Request.GetQuery(expand: expand))
    }
}
