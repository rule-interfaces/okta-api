public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct PushProviders: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var pushProviders: Okta.Path.Api.V1.PushProviders { .init(contract: contract) }
}

extension Okta.Path.Api.V1.PushProviders {
    public func list(type: OktaContracts5.Api.V1.PushProviders.Request.ListQuery.TypeValue? = nil) async throws(Okta.Failure) -> [OktaContracts5.Api.V1.PushProviders.Reply.List] {
        try await self.contract.api.v1.pushProviders.list(OktaContracts5.Api.V1.PushProviders.Request.ListQuery(type: type))
    }

    public func create(_ request: OktaContracts5.Api.V1.PushProviders.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts5.Api.V1.PushProviders.Reply.Create {
        try await self.contract.api.v1.pushProviders.create(request)
    }
}
