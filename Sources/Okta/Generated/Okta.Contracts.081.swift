public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct HookKeysStep: Sendable {
        package let contract: OktaContracts.API
        package let id: String
    }
}

extension Okta.Path.Api.V1 {
    public func hookKeys(_ id: String) -> Okta.Path.Api.V1.HookKeysStep { .init(contract: contract, id: id) }
}

extension Okta.Path.Api.V1.HookKeysStep {
    public func get() async throws(Okta.Failure) -> Okta.HookKey { try await self.contract.api.v1.hookKeys.get(id: self.id) }

    public func replace(name: String? = nil) async throws(Okta.Failure) -> Okta.DetailedHookKeyInstance {
        try await self.contract.api.v1.hookKeys.replace(id: self.id, OktaContracts3.Api.V1.HookKeys.Request.Replace(name: name))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.hookKeys.delete(id: self.id) }
}
