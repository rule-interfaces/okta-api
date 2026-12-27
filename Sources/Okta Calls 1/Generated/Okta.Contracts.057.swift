public import JSON
public import Okta_Types

extension Okta.Path.WellKnown {
    public struct Webauthn: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WellKnown {
    public var webauthn: Okta.Path.WellKnown.Webauthn { .init(contract: contract) }
}

extension Okta.Path.WellKnown.Webauthn {
    public func get() async throws(Okta.Failure) -> JSON { try await self.contract.wellKnown.webauthn.get() }
}
