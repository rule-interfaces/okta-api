import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Org {
    public struct Preferences: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org {
    public var preferences: Okta.Path.Api.V1.Org.Preferences { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Preferences {
    public func get() async throws(Okta.Failure) -> Okta.OrgPreferences { try await self.contract.api.v1.org.preferences.get() }
}
