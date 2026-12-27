public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct Features: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var features: Okta.Path.Api.V1.AppsStep.Features { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Features {
    public func list() async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Apps.Features.Reply.List] { try await self.contract.api.v1.apps.features.list(appId: self.appId) }
}
