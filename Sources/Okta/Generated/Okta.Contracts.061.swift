public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct FeaturesStep: Sendable {
        package let contract: OktaContracts.API
        package let featureId: String
    }
}

extension Okta.Path.Api.V1 {
    public func features(_ featureId: String) -> Okta.Path.Api.V1.FeaturesStep { .init(contract: contract, featureId: featureId) }
}

extension Okta.Path.Api.V1.FeaturesStep {
    public func get() async throws(Okta.Failure) -> Okta.Feature { try await self.contract.api.v1.features.get(featureId: self.featureId) }
}
