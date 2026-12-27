import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let policyId: String
        package let ruleId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep.Lifecycle.Activate {
        .init(contract: contract, authServerId: authServerId, policyId: policyId, ruleId: ruleId)
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) {
        try await self.contract.api.v1.authorizationServers.policies.rules.lifecycle.activate(authServerId: self.authServerId, policyId: self.policyId, ruleId: self.ruleId)
    }
}
