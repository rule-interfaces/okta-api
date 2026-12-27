public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let customTelephonyProviderId: String
    }
}

extension Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle.Deactivate { .init(contract: contract, customTelephonyProviderId: customTelephonyProviderId) }
}

extension Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse {
        try await self.contract.api.v1.telephonyProviders.lifecycle.deactivate(customTelephonyProviderId: self.customTelephonyProviderId)
    }
}
