public import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct BehaviorsStep: Sendable {
        package let contract: OktaContracts.API
        package let behaviorId: String
    }
}

extension Okta.Path.Api.V1 {
    public func behaviors(_ behaviorId: String) -> Okta.Path.Api.V1.BehaviorsStep { .init(contract: contract, behaviorId: behaviorId) }
}

extension Okta.Path.Api.V1.BehaviorsStep {
    public func get() async throws(Okta.Failure) -> OktaContracts2.Api.V1.Behaviors.Reply.Get { try await self.contract.api.v1.behaviors.get(behaviorId: self.behaviorId) }

    public func replace(_ request: OktaContracts2.Api.V1.Behaviors.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts2.Api.V1.Behaviors.Reply.Replace {
        try await self.contract.api.v1.behaviors.replace(behaviorId: self.behaviorId, request)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.behaviors.delete(behaviorId: self.behaviorId) }
}
