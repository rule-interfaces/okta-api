public import JSON
public import Okta_Types

extension Okta.Path.WellKnown {
    public struct AppleAppSiteAssociation: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WellKnown {
    public var appleAppSiteAssociation: Okta.Path.WellKnown.AppleAppSiteAssociation { .init(contract: contract) }
}

extension Okta.Path.WellKnown.AppleAppSiteAssociation {
    public func get() async throws(Okta.Failure) -> JSON { try await self.contract.wellKnown.appleAppSiteAssociation.get() }
}
