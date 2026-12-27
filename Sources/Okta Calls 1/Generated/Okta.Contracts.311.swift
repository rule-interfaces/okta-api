public import Okta_Types

extension Okta.Path.Api.V1.BehaviorsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let behaviorId: String
    }
}

extension Okta.Path.Api.V1.BehaviorsStep {
    public var lifecycle: Okta.Path.Api.V1.BehaviorsStep.Lifecycle { .init(contract: contract, behaviorId: behaviorId) }
}
