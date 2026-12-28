public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct FirstPartyAppSettingsStep: Sendable {
        package let contract: OktaContracts.API
        package let appName: String
    }
}

extension Okta.Path.Api.V1 {
    public func firstPartyAppSettings(_ appName: String) -> Okta.Path.Api.V1.FirstPartyAppSettingsStep { .init(contract: contract, appName: appName) }
}

extension Okta.Path.Api.V1.FirstPartyAppSettingsStep {
    public func get() async throws(Okta.Failure) -> Okta.AdminConsoleSettings { try await self.contract.api.v1.firstPartyAppSettings.get(appName: self.appName) }

    public func replace(sessionIdleTimeoutMinutes: Int64? = nil, sessionMaxLifetimeMinutes: Int64? = nil) async throws(Okta.Failure) -> Okta.AdminConsoleSettings {
        try await self.contract.api.v1.firstPartyAppSettings.replace(
            appName: self.appName,
            OktaContracts3.Api.V1.FirstPartyAppSettings.Request.Replace(sessionIdleTimeoutMinutes: sessionIdleTimeoutMinutes, sessionMaxLifetimeMinutes: sessionMaxLifetimeMinutes)
        )
    }
}
