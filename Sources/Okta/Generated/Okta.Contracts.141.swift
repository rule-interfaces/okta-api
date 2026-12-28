public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.SecurityEventsProvidersStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let securityEventProviderId: String
    }
}

extension Okta.Path.Api.V1.SecurityEventsProvidersStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.SecurityEventsProvidersStep.Lifecycle.Activate { .init(contract: contract, securityEventProviderId: securityEventProviderId) }
}

extension Okta.Path.Api.V1.SecurityEventsProvidersStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.SecurityEventsProviderResponse {
        try await self.contract.api.v1.securityEventsProviders.lifecycle.activate(securityEventProviderId: self.securityEventProviderId)
    }
}
