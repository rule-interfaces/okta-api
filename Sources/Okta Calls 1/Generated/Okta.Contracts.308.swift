import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let policyId: String
        package let ruleId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep.Lifecycle.Deactivate {
        .init(contract: contract, authServerId: authServerId, policyId: policyId, ruleId: ruleId)
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) {
        try await self.contract.api.v1.authorizationServers.policies.rules.lifecycle.deactivate(authServerId: self.authServerId, policyId: self.policyId, ruleId: self.ruleId)
    }
}
