public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let customTelephonyProviderId: String
    }
}

extension Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle.Activate { .init(contract: contract, customTelephonyProviderId: customTelephonyProviderId) }
}

extension Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse {
        try await self.contract.api.v1.telephonyProviders.lifecycle.activate(customTelephonyProviderId: self.customTelephonyProviderId)
    }
}
