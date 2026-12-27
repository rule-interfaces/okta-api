public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct Policies: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public var policies: Okta.Path.Api.V1.AuthorizationServersStep.Policies { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Policies {
    public func list() async throws(Okta.Failure) -> [Okta.AuthorizationServerPolicy] { try await self.contract.api.v1.authorizationServers.policies.list(authServerId: self.authServerId) }

    public func create(
        id: String? = nil,
        type: String? = nil,
        name: String? = nil,
        conditions: Okta.AuthorizationServerPolicyConditions? = nil,
        description: String? = nil,
        priority: Int64? = nil,
        status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create.Status? = nil,
        system: Bool? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        links: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create.Links? = nil
    ) async throws(Okta.Failure) -> Okta.AuthorizationServerPolicy {
        try await self.contract.api.v1.authorizationServers.policies.create(
            authServerId: self.authServerId,
            OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create(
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
}
