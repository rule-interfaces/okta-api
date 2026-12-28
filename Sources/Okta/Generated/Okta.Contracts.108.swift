public import Okta_Calls_1
public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct InlineHooksStep: Sendable {
        package let contract: OktaContracts.API
        package let inlineHookId: String
    }
}

extension Okta.Path.Api.V1 {
    public func inlineHooks(_ inlineHookId: String) -> Okta.Path.Api.V1.InlineHooksStep { .init(contract: contract, inlineHookId: inlineHookId) }
}

extension Okta.Path.Api.V1.InlineHooksStep {
    public func get() async throws(Okta.Failure) -> Okta.InlineHook { try await self.contract.api.v1.inlineHooks.get(inlineHookId: self.inlineHookId) }

    public func update(channel: Okta.InlineHookChannelCreate? = nil, name: String? = nil, version: String? = nil) async throws(Okta.Failure) -> Okta.InlineHook {
        try await self.contract.api.v1.inlineHooks.update(inlineHookId: self.inlineHookId, OktaContracts4.Api.V1.InlineHooks.Request.Update(channel: channel, name: name, version: version))
    }

    public func replace(channel: Okta.InlineHookChannelCreate? = nil, name: String? = nil, version: String? = nil) async throws(Okta.Failure) -> Okta.InlineHook {
        try await self.contract.api.v1.inlineHooks.replace(inlineHookId: self.inlineHookId, OktaContracts4.Api.V1.InlineHooks.Request.Replace(channel: channel, name: name, version: version))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.inlineHooks.delete(inlineHookId: self.inlineHookId) }

    public func execute(_ request: OktaContracts4.Api.V1.InlineHooks.Request.ExecuteBody) async throws(Okta.Failure) -> OktaContracts4.Api.V1.InlineHooks.Reply.Execute {
        try await self.contract.api.v1.inlineHooks.execute(inlineHookId: self.inlineHookId, request)
    }
}
