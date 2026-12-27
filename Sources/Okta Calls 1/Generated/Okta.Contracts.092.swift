import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.Groups.RulesStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let groupRuleId: String
    }
}

extension Okta.Path.Api.V1.Groups.RulesStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.Groups.RulesStep.Lifecycle.Deactivate { .init(contract: contract, groupRuleId: groupRuleId) }
}

extension Okta.Path.Api.V1.Groups.RulesStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.groups.rules.lifecycle.deactivate(groupRuleId: self.groupRuleId) }
}
