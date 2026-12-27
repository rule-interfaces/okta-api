public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct TelephonyProviders: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var telephonyProviders: Okta.Path.Api.V1.TelephonyProviders { .init(contract: contract) }
}

extension Okta.Path.Api.V1.TelephonyProviders {
    public func list() async throws(Okta.Failure) -> [Okta.CustomTelephonyProviderCredentialResponse] { try await self.contract.api.v1.telephonyProviders.list() }

    public func create(
        providerAuthToken: String? = nil,
        providerCapability: String? = nil,
        providerName: OktaContracts5.Api.V1.TelephonyProviders.Request.Create.ProviderName? = nil,
        providerSettings: Okta.CustomTelephonyProviderSettings? = nil,
        providerSid: String? = nil
    ) async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse {
        try await self.contract.api.v1.telephonyProviders.create(
            OktaContracts5.Api.V1.TelephonyProviders.Request.Create(
                providerAuthToken: providerAuthToken,
                providerCapability: providerCapability,
                providerName: providerName,
                providerSettings: providerSettings,
                providerSid: providerSid
            )
        )
    }
}
