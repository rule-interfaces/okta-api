public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct InlineHooks: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var inlineHooks: Okta.Path.Api.V1.InlineHooks { .init(contract: contract) }
}

extension Okta.Path.Api.V1.InlineHooks {
    public func list(type: OktaContracts4.Api.V1.InlineHooks.Request.ListQuery.TypeValue? = nil) async throws(Okta.Failure) -> [Okta.InlineHook] {
        try await self.contract.api.v1.inlineHooks.list(OktaContracts4.Api.V1.InlineHooks.Request.ListQuery(type: type))
    }

    public func create(
        channel: Okta.InlineHookChannelCreate? = nil,
        name: String? = nil,
        type: OktaContracts4.Api.V1.InlineHooks.Request.Create.TypeValue? = nil,
        version: String? = nil
    ) async throws(Okta.Failure) -> Okta.InlineHookCreateResponse {
        try await self.contract.api.v1.inlineHooks.create(OktaContracts4.Api.V1.InlineHooks.Request.Create(channel: channel, name: name, type: type, version: version))
    }
}
