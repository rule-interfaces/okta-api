public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct ClaimsStep: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let claimId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public func claims(_ claimId: String) -> Okta.Path.Api.V1.AuthorizationServersStep.ClaimsStep { .init(contract: contract, authServerId: authServerId, claimId: claimId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.ClaimsStep {
    public func get() async throws(Okta.Failure) -> Okta.OAuth2Claim { try await self.contract.api.v1.authorizationServers.claims.get(authServerId: self.authServerId, claimId: self.claimId) }

    public func replace(
        alwaysIncludeInToken: Bool? = nil,
        claimType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.ClaimType? = nil,
        conditions: Okta.OAuth2ClaimConditions? = nil,
        groupFilterType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.GroupFilterType? = nil,
        id: String? = nil,
        name: String? = nil,
        status: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.Status? = nil,
        system: Bool? = nil,
        value: String? = nil,
        valueType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.ValueType? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.OAuth2Claim {
        try await self.contract.api.v1.authorizationServers.claims.replace(
            authServerId: self.authServerId,
            claimId: self.claimId,
            OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace(
                alwaysIncludeInToken: alwaysIncludeInToken,
                claimType: claimType,
                conditions: conditions,
                groupFilterType: groupFilterType,
                id: id,
                name: name,
                status: status,
                system: system,
                value: value,
                valueType: valueType,
                links: links
            )
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.authorizationServers.claims.delete(authServerId: self.authServerId, claimId: self.claimId) }
}
