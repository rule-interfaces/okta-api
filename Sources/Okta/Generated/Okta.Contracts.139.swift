public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct SecurityEventsProvidersStep: Sendable {
        package let contract: OktaContracts.API
        package let securityEventProviderId: String
    }
}

extension Okta.Path.Api.V1 {
    public func securityEventsProviders(_ securityEventProviderId: String) -> Okta.Path.Api.V1.SecurityEventsProvidersStep {
        .init(contract: contract, securityEventProviderId: securityEventProviderId)
    }
}

extension Okta.Path.Api.V1.SecurityEventsProvidersStep {
    public func get() async throws(Okta.Failure) -> Okta.SecurityEventsProviderResponse {
        try await self.contract.api.v1.securityEventsProviders.get(securityEventProviderId: self.securityEventProviderId)
    }

    public func replace(
        name: String,
        settings: OktaContracts5.Api.V1.SecurityEventsProviders.Request.Replace.Settings,
        type: String
    ) async throws(Okta.Failure) -> Okta.SecurityEventsProviderResponse {
        try await self.contract.api.v1.securityEventsProviders.replace(
            securityEventProviderId: self.securityEventProviderId,
            OktaContracts5.Api.V1.SecurityEventsProviders.Request.Replace(name: name, settings: settings, type: type)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.securityEventsProviders.delete(securityEventProviderId: self.securityEventProviderId) }
}
