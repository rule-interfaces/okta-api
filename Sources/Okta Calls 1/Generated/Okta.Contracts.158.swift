import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Org.Preferences {
    public struct HideEndUserFooter: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Preferences {
    public var hideEndUserFooter: Okta.Path.Api.V1.Org.Preferences.HideEndUserFooter { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Preferences.HideEndUserFooter {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.OrgPreferences { try await self.contract.api.v1.org.preferences.hideEndUserFooter() }
}
