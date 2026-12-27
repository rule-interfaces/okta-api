public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.FeaturesStep {
    public struct Dependencies: Sendable {
        package let contract: OktaContracts.API
        package let featureId: String
    }
}

extension Okta.Path.Api.V1.FeaturesStep {
    public var dependencies: Okta.Path.Api.V1.FeaturesStep.Dependencies { .init(contract: contract, featureId: featureId) }
}

extension Okta.Path.Api.V1.FeaturesStep.Dependencies {
    public func list() async throws(Okta.Failure) -> [Okta.Feature] { try await self.contract.api.v1.features.dependencies.list(featureId: self.featureId) }
}
