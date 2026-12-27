public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct FeaturesStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let featureName: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public func features(_ featureName: String) -> Okta.Path.Api.V1.AppsStep.FeaturesStep { .init(contract: contract, appId: appId, featureName: featureName) }
}

extension Okta.Path.Api.V1.AppsStep.FeaturesStep {
    public func get() async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Features.Reply.Get {
        try await self.contract.api.v1.apps.features.get(appId: self.appId, featureName: self.featureName)
    }

    public func replace(_ request: OktaContracts1.Api.V1.Apps.Features.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Features.Reply.Replace {
        try await self.contract.api.v1.apps.features.replace(appId: self.appId, featureName: self.featureName, request)
    }
}
