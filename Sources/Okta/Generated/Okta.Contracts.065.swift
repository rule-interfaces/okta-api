public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct FeatureLifecycle: Sendable {
        package let contract: OktaContracts.API
        package let featureId: String
        package let lifecycle: String
    }
}

extension Okta.Path.Api.V1 {
    public func featureLifecycle(_ featureId: String, _ lifecycle: String) -> Okta.Path.Api.V1.FeatureLifecycle { .init(contract: contract, featureId: featureId, lifecycle: lifecycle) }
}

extension Okta.Path.Api.V1.FeatureLifecycle {
    public func update(mode: String? = nil) async throws(Okta.Failure) -> Okta.Feature {
        try await self.contract.api.v1.features.update(featureId: self.featureId, lifecycle: self.lifecycle, OktaContracts3.Api.V1.Features.Request.UpdateQuery(mode: mode))
    }
}
