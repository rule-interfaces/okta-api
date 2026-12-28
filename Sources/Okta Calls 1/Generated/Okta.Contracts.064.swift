public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct AuthorizationServers: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var authorizationServers: Okta.Path.Api.V1.AuthorizationServers { .init(contract: contract) }
}

extension Okta.Path.Api.V1.AuthorizationServers {
    public func list(q: String? = nil, limit: Int32? = nil, after: String? = nil) async throws(Okta.Failure) -> [Okta.AuthorizationServer] {
        try await self.contract.api.v1.authorizationServers.list(OktaContracts2.Api.V1.AuthorizationServers.Request.ListQuery(q: q, limit: limit, after: after))
    }

    public func create(
        accessTokenEncryptedResponseAlgorithm: OktaContracts2.Api.V1.AuthorizationServers.Request.Create.AccessTokenEncryptedResponseAlgorithm? = nil,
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
        status: OktaContracts2.Api.V1.AuthorizationServers.Request.Create.Status? = nil,
        links: Okta.AuthServerLinks? = nil
    ) async throws(Okta.Failure) -> Okta.AuthorizationServer {
        try await self.contract.api.v1.authorizationServers.create(
            Self.createRequest(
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
    private static func createRequest(
        accessTokenEncryptedResponseAlgorithm: OktaContracts2.Api.V1.AuthorizationServers.Request.Create.AccessTokenEncryptedResponseAlgorithm? = nil,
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
        status: OktaContracts2.Api.V1.AuthorizationServers.Request.Create.Status? = nil,
        links: Okta.AuthServerLinks? = nil
    ) -> OktaContracts2.Api.V1.AuthorizationServers.Request.Create {
        OktaContracts2.Api.V1.AuthorizationServers.Request.Create(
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
}
