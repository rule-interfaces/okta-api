public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct TelephonyProvidersStep: Sendable {
        package let contract: OktaContracts.API
        package let customTelephonyProviderId: String
    }
}

extension Okta.Path.Api.V1 {
    public func telephonyProviders(_ customTelephonyProviderId: String) -> Okta.Path.Api.V1.TelephonyProvidersStep { .init(contract: contract, customTelephonyProviderId: customTelephonyProviderId) }
}

extension Okta.Path.Api.V1.TelephonyProvidersStep {
    public func get() async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse {
        try await self.contract.api.v1.telephonyProviders.get(customTelephonyProviderId: self.customTelephonyProviderId)
    }

    public func update(
        id: String? = nil,
        providerAuthToken: String? = nil,
        providerSettings: Okta.CustomTelephonyProviderSettings? = nil,
        providerSid: String? = nil
    ) async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse {
        try await self.contract.api.v1.telephonyProviders.update(
            customTelephonyProviderId: self.customTelephonyProviderId,
            OktaContracts5.Api.V1.TelephonyProviders.Request.Update(id: id, providerAuthToken: providerAuthToken, providerSettings: providerSettings, providerSid: providerSid)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.telephonyProviders.delete(customTelephonyProviderId: self.customTelephonyProviderId) }

    public func setAsPrimary() async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse {
        try await self.contract.api.v1.telephonyProviders.setAsPrimary(customTelephonyProviderId: self.customTelephonyProviderId)
    }

    public func test(countryCodeIso2: String? = nil, factor: OktaContracts5.Api.V1.TelephonyProviders.Request.Test.Factor? = nil, phoneNumber: String? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.telephonyProviders.test(
            customTelephonyProviderId: self.customTelephonyProviderId,
            OktaContracts5.Api.V1.TelephonyProviders.Request.Test(countryCodeIso2: countryCodeIso2, factor: factor, phoneNumber: phoneNumber)
        )
    }
}
