public import JSON
public import Okta_Types

extension Okta.Path.WellKnown {
    public struct AssetlinksJson: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WellKnown {
    public var assetlinksJson: Okta.Path.WellKnown.AssetlinksJson { .init(contract: contract) }
}

extension Okta.Path.WellKnown.AssetlinksJson {
    public func list() async throws(Okta.Failure) -> [JSON] { try await self.contract.wellKnown.assetlinksJson.list() }
}
