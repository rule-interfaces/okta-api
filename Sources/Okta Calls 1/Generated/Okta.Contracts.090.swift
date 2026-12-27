public import Okta_Types

extension Okta.Path.Api.V1.Groups.RulesStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let groupRuleId: String
    }
}

extension Okta.Path.Api.V1.Groups.RulesStep {
    public var lifecycle: Okta.Path.Api.V1.Groups.RulesStep.Lifecycle { .init(contract: contract, groupRuleId: groupRuleId) }
}
