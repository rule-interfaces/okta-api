public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct ScopesStep: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let scopeId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public func scopes(_ scopeId: String) -> Okta.Path.Api.V1.AuthorizationServersStep.ScopesStep { .init(contract: contract, authServerId: authServerId, scopeId: scopeId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.ScopesStep {
    public func get() async throws(Okta.Failure) -> Okta.OAuth2Scope { try await self.contract.api.v1.authorizationServers.scopes.get(authServerId: self.authServerId, scopeId: self.scopeId) }

    public func replace(
        name: String,
        consent: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace.Consent? = nil,
        default: Bool? = nil,
        description: String? = nil,
        displayName: String? = nil,
        id: String? = nil,
        metadataPublish: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace.MetadataPublish? = nil,
        optional: Bool? = nil,
        system: Bool? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.OAuth2Scope {
        try await self.contract.api.v1.authorizationServers.scopes.replace(
            authServerId: self.authServerId,
            scopeId: self.scopeId,
            OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace(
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

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.authorizationServers.scopes.delete(authServerId: self.authServerId, scopeId: self.scopeId) }
}
