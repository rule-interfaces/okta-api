public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct Scopes: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public var scopes: Okta.Path.Api.V1.AuthorizationServersStep.Scopes { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Scopes {
    public func list(q: String? = nil, filter: String? = nil, after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> [Okta.OAuth2Scope] {
        try await self.contract.api.v1.authorizationServers.scopes.list(
            authServerId: self.authServerId,
            OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.ListQuery(q: q, filter: filter, after: after, limit: limit)
        )
    }

    public func create(
        name: String,
        consent: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create.Consent? = nil,
        default: Bool? = nil,
        description: String? = nil,
        displayName: String? = nil,
        id: String? = nil,
        metadataPublish: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create.MetadataPublish? = nil,
        optional: Bool? = nil,
        system: Bool? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.OAuth2Scope {
        try await self.contract.api.v1.authorizationServers.scopes.create(
            authServerId: self.authServerId,
            OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create(
                name: name,
                consent: consent,
                default: `default`,
                description: description,
                displayName: displayName,
                id: id,
                metadataPublish: metadataPublish,
                optional: optional,
                system: system,
                links: links
            )
        )
    }
}
