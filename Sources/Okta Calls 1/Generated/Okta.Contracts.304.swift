public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep {
    public struct Rules: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let policyId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep {
    public var rules: Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.Rules { .init(contract: contract, authServerId: authServerId, policyId: policyId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.Rules {
    public func list() async throws(Okta.Failure) -> [Okta.AuthorizationServerPolicyRule] {
        try await self.contract.api.v1.authorizationServers.policies.rules.list(authServerId: self.authServerId, policyId: self.policyId)
    }

    public func create(
        conditions: Okta.AuthorizationServerPolicyRuleConditions,
        name: String,
        actions: Okta.AuthorizationServerPolicyRuleActions? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        priority: Int64? = nil,
        status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create.Status? = nil,
        system: Bool? = nil,
        links: Okta.LinksSelfAndLifecycle? = nil
    ) async throws(Okta.Failure) -> Okta.AuthorizationServerPolicyRule {
        try await self.contract.api.v1.authorizationServers.policies.rules.create(
            authServerId: self.authServerId,
            policyId: self.policyId,
            OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create(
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
}
