public import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.BehaviorsStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let behaviorId: String
    }
}

extension Okta.Path.Api.V1.BehaviorsStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.BehaviorsStep.Lifecycle.Activate { .init(contract: contract, behaviorId: behaviorId) }
}

extension Okta.Path.Api.V1.BehaviorsStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) -> OktaContracts2.Api.V1.Behaviors.Lifecycle.Activate.Reply.CallAsFunction {
        try await self.contract.api.v1.behaviors.lifecycle.activate(behaviorId: self.behaviorId)
    }
}
