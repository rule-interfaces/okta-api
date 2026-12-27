import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct HookKeys: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var hookKeys: Okta.Path.Api.V1.HookKeys { .init(contract: contract) }
}

extension Okta.Path.Api.V1.HookKeys {
    public func list() async throws(Okta.Failure) -> [Okta.HookKey] { try await self.contract.api.v1.hookKeys.list() }

    public func create(name: String? = nil) async throws(Okta.Failure) -> Okta.DetailedHookKeyInstance {
        try await self.contract.api.v1.hookKeys.create(OktaContracts3.Api.V1.HookKeys.Request.Create(name: name))
    }
}
