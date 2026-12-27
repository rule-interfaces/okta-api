public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep {
    public struct RulesStep: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let policyId: String
        package let ruleId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep {
    public func rules(_ ruleId: String) -> Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep {
        .init(contract: contract, authServerId: authServerId, policyId: policyId, ruleId: ruleId)
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep {
    public func get() async throws(Okta.Failure) -> Okta.AuthorizationServerPolicyRule {
        try await self.contract.api.v1.authorizationServers.policies.rules.get(authServerId: self.authServerId, policyId: self.policyId, ruleId: self.ruleId)
    }

    public func replace(
        conditions: Okta.AuthorizationServerPolicyRuleConditions,
        name: String,
        actions: Okta.AuthorizationServerPolicyRuleActions? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        priority: Int64? = nil,
        status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace.Status? = nil,
        system: Bool? = nil,
        links: Okta.LinksSelfAndLifecycle? = nil
    ) async throws(Okta.Failure) -> Okta.AuthorizationServerPolicyRule {
        try await self.contract.api.v1.authorizationServers.policies.rules.replace(
            authServerId: self.authServerId,
            policyId: self.policyId,
            ruleId: self.ruleId,
            OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace(
                conditions: conditions,
                name: name,
                actions: actions,
                created: created,
                id: id,
                lastUpdated: lastUpdated,
                priority: priority,
                status: status,
                system: system,
                links: links
            )
        )
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.authorizationServers.policies.rules.delete(authServerId: self.authServerId, policyId: self.policyId, ruleId: self.ruleId)
    }
}
