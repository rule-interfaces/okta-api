import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Org.Preferences {
    public struct ShowEndUserFooter: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Preferences {
    public var showEndUserFooter: Okta.Path.Api.V1.Org.Preferences.ShowEndUserFooter { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Preferences.ShowEndUserFooter {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.OrgPreferences { try await self.contract.api.v1.org.preferences.showEndUserFooter() }
}
