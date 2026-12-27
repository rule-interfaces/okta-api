public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct Claims: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public var claims: Okta.Path.Api.V1.AuthorizationServersStep.Claims { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Claims {
    public func list() async throws(Okta.Failure) -> [Okta.OAuth2Claim] { try await self.contract.api.v1.authorizationServers.claims.list(authServerId: self.authServerId) }

    public func create(
        alwaysIncludeInToken: Bool? = nil,
        claimType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.ClaimType? = nil,
        conditions: Okta.OAuth2ClaimConditions? = nil,
        groupFilterType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.GroupFilterType? = nil,
        id: String? = nil,
        name: String? = nil,
        status: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.Status? = nil,
        system: Bool? = nil,
        value: String? = nil,
        valueType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.ValueType? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.OAuth2Claim {
        try await self.contract.api.v1.authorizationServers.claims.create(
            authServerId: self.authServerId,
            OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create(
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
}
