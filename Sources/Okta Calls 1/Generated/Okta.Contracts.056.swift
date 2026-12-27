public import Okta_Types
public import Okta_Types_2

extension Okta.Path.WellKnown {
    public struct SsfConfiguration: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WellKnown {
    public var ssfConfiguration: Okta.Path.WellKnown.SsfConfiguration { .init(contract: contract) }
}

extension Okta.Path.WellKnown.SsfConfiguration {
    public func get() async throws(Okta.Failure) -> Okta.WellKnownSSFMetadata { try await self.contract.wellKnown.ssfConfiguration.get() }
}
