public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct PoliciesStep: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let policyId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public func policies(_ policyId: String) -> Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep { .init(contract: contract, authServerId: authServerId, policyId: policyId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep {
    public func get() async throws(Okta.Failure) -> Okta.AuthorizationServerPolicy {
        try await self.contract.api.v1.authorizationServers.policies.get(authServerId: self.authServerId, policyId: self.policyId)
    }

    public func replace(
        id: String? = nil,
        type: String? = nil,
        name: String? = nil,
        conditions: Okta.AuthorizationServerPolicyConditions? = nil,
        description: String? = nil,
        priority: Int64? = nil,
        status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace.Status? = nil,
        system: Bool? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        links: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace.Links? = nil
    ) async throws(Okta.Failure) -> Okta.AuthorizationServerPolicy {
        try await self.contract.api.v1.authorizationServers.policies.replace(
            authServerId: self.authServerId,
            policyId: self.policyId,
            OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace(
                id: id,
                type: type,
                name: name,
                conditions: conditions,
                description: description,
                priority: priority,
                status: status,
                system: system,
                created: created,
                lastUpdated: lastUpdated,
                links: links
            )
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.authorizationServers.policies.delete(authServerId: self.authServerId, policyId: self.policyId) }
}
