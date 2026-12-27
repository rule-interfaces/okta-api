public import Okta_Types
public import Okta_Types_2

extension Okta.Path.WellKnown {
    public struct AppAuthenticatorConfiguration: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WellKnown {
    public var appAuthenticatorConfiguration: Okta.Path.WellKnown.AppAuthenticatorConfiguration { .init(contract: contract) }
}

extension Okta.Path.WellKnown.AppAuthenticatorConfiguration {
    public func list(oauthClientId: String) async throws(Okta.Failure) -> [Okta.WellKnownAppAuthenticatorConfiguration] {
        try await self.contract.wellKnown.appAuthenticatorConfiguration.list(OktaContracts.API.WellKnown.AppAuthenticatorConfiguration.Request.ListQuery(oauthClientId: oauthClientId))
    }
}
