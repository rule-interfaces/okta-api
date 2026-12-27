public import Okta_Types
public import Okta_Types_2

extension Okta.Path.WellKnown {
    public struct OktaOrganization: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WellKnown {
    public var oktaOrganization: Okta.Path.WellKnown.OktaOrganization { .init(contract: contract) }
}

extension Okta.Path.WellKnown.OktaOrganization {
    public func get() async throws(Okta.Failure) -> Okta.WellKnownOrgMetadata { try await self.contract.wellKnown.oktaOrganization.get() }
}
