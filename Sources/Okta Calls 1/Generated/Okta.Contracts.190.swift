public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct SecurityEventsProviders: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var securityEventsProviders: Okta.Path.Api.V1.SecurityEventsProviders { .init(contract: contract) }
}

extension Okta.Path.Api.V1.SecurityEventsProviders {
    public func list() async throws(Okta.Failure) -> [Okta.SecurityEventsProviderResponse] { try await self.contract.api.v1.securityEventsProviders.list() }

    public func create(name: String, settings: OktaContracts5.Api.V1.SecurityEventsProviders.Request.Create.Settings, type: String) async throws(Okta.Failure) -> Okta.SecurityEventsProviderResponse {
        try await self.contract.api.v1.securityEventsProviders.create(OktaContracts5.Api.V1.SecurityEventsProviders.Request.Create(name: name, settings: settings, type: type))
    }
}
