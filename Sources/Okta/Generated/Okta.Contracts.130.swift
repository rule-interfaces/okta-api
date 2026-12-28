public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct PushProvidersStep: Sendable {
        package let contract: OktaContracts.API
        package let pushProviderId: String
    }
}

extension Okta.Path.Api.V1 {
    public func pushProviders(_ pushProviderId: String) -> Okta.Path.Api.V1.PushProvidersStep { .init(contract: contract, pushProviderId: pushProviderId) }
}

extension Okta.Path.Api.V1.PushProvidersStep {
    public func get() async throws(Okta.Failure) -> OktaContracts5.Api.V1.PushProviders.Reply.Get { try await self.contract.api.v1.pushProviders.get(pushProviderId: self.pushProviderId) }

    public func replace(_ request: OktaContracts5.Api.V1.PushProviders.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts5.Api.V1.PushProviders.Reply.Replace {
        try await self.contract.api.v1.pushProviders.replace(pushProviderId: self.pushProviderId, request)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.pushProviders.delete(pushProviderId: self.pushProviderId) }
}
