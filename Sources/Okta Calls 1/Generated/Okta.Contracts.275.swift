public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct AuthorizationServersStep: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1 {
    public func authorizationServers(_ authServerId: String) -> Okta.Path.Api.V1.AuthorizationServersStep { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public func get() async throws(Okta.Failure) -> Okta.AuthorizationServer { try await self.contract.api.v1.authorizationServers.get(authServerId: self.authServerId) }

    public func replace(
        accessTokenEncryptedResponseAlgorithm: OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.AccessTokenEncryptedResponseAlgorithm? = nil,
        audiences: [String]? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        credentials: Okta.AuthorizationServerCredentials? = nil,
        description: String? = nil,
        id: String? = nil,
        issuer: String? = nil,
        issuerMode: String? = nil,
        jwks: Okta.ResourceServerJsonWebKeys? = nil,
        jwksUri: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        status: OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.Status? = nil,
        links: Okta.AuthServerLinks? = nil
    ) async throws(Okta.Failure) -> Okta.AuthorizationServer {
        try await self.contract.api.v1.authorizationServers.replace(
            authServerId: self.authServerId,
            Self.replaceRequest(
                accessTokenEncryptedResponseAlgorithm: accessTokenEncryptedResponseAlgorithm,
                audiences: audiences,
                created: created,
                credentials: credentials,
                description: description,
                id: id,
                issuer: issuer,
                issuerMode: issuerMode,
                jwks: jwks,
                jwksUri: jwksUri,
                lastUpdated: lastUpdated,
                name: name,
                status: status,
                links: links
            )
        )
    }

    @inline(never)
    private static func replaceRequest(
        accessTokenEncryptedResponseAlgorithm: OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.AccessTokenEncryptedResponseAlgorithm? = nil,
        audiences: [String]? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        credentials: Okta.AuthorizationServerCredentials? = nil,
        description: String? = nil,
        id: String? = nil,
        issuer: String? = nil,
        issuerMode: String? = nil,
        jwks: Okta.ResourceServerJsonWebKeys? = nil,
        jwksUri: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        status: OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.Status? = nil,
        links: Okta.AuthServerLinks? = nil
    ) -> OktaContracts2.Api.V1.AuthorizationServers.Request.Replace {
        OktaContracts2.Api.V1.AuthorizationServers.Request.Replace(
            accessTokenEncryptedResponseAlgorithm: accessTokenEncryptedResponseAlgorithm,
            audiences: audiences,
            created: created,
            credentials: credentials,
            description: description,
            id: id,
            issuer: issuer,
            issuerMode: issuerMode,
            jwks: jwks,
            jwksUri: jwksUri,
            lastUpdated: lastUpdated,
            name: name,
            status: status,
            links: links
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.authorizationServers.delete(authServerId: self.authServerId) }
}
