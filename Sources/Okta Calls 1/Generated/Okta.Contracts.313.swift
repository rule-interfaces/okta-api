public import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.BehaviorsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let behaviorId: String
    }
}

extension Okta.Path.Api.V1.BehaviorsStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.BehaviorsStep.Lifecycle.Deactivate { .init(contract: contract, behaviorId: behaviorId) }
}

extension Okta.Path.Api.V1.BehaviorsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate.Reply.CallAsFunction {
        try await self.contract.api.v1.behaviors.lifecycle.deactivate(behaviorId: self.behaviorId)
    }
}
