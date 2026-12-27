public import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials {
    public struct Keys: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials {
    public var keys: Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.Keys { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.Keys {
    public func list() async throws(Okta.Failure) -> [Okta.OAuth2ResourceServerJsonWebKey] {
        try await self.contract.api.v1.authorizationServers.resourceservercredentials.keys.list(authServerId: self.authServerId)
    }

    public func create(
        e: String? = nil,
        kid: String? = nil,
        kty: String? = nil,
        n: String? = nil,
        status: OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Request.Create.Status? = nil,
        use: String? = nil
    ) async throws(Okta.Failure) -> Okta.OAuth2ResourceServerJsonWebKey {
        try await self.contract.api.v1.authorizationServers.resourceservercredentials.keys.create(
            authServerId: self.authServerId,
            OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Request.Create(e: e, kid: kid, kty: kty, n: n, status: status, use: use)
        )
    }
}
