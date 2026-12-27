import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.HookKeys {
    public struct PublicStep: Sendable {
        package let contract: OktaContracts.API
        package let keyId: String
    }
}

extension Okta.Path.Api.V1.HookKeys {
    public func `public`(_ keyId: String) -> Okta.Path.Api.V1.HookKeys.PublicStep { .init(contract: contract, keyId: keyId) }
}

extension Okta.Path.Api.V1.HookKeys.PublicStep {
    public func get() async throws(Okta.Failure) -> Okta.Embedded { try await self.contract.api.v1.hookKeys.`public`.get(keyId: self.keyId) }
}
