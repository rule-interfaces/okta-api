public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep {
    public struct Grants: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var grants: Okta.Path.Api.V1.AppsStep.Grants { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Grants {
    public func list(expand: String? = nil) async throws(Okta.Failure) -> [Okta.OAuth2ScopeConsentGrant] {
        try await self.contract.api.v1.apps.grants.list(appId: self.appId, OktaContracts1.Api.V1.Apps.Grants.Request.ListQuery(expand: expand))
    }

    public func create(
        issuer: String,
        scopeId: String,
        clientId: String? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBy: Okta.OAuth2Actor? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        source: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Source? = nil,
        status: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Status? = nil,
        userId: String? = nil,
        embedded: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Embedded? = nil,
        links: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Links? = nil
    ) async throws(Okta.Failure) -> Okta.OAuth2ScopeConsentGrant {
        try await self.contract.api.v1.apps.grants.create(
            appId: self.appId,
            OktaContracts1.Api.V1.Apps.Grants.Request.Create(
                issuer: issuer,
                scopeId: scopeId,
                clientId: clientId,
                created: created,
                createdBy: createdBy,
                id: id,
                lastUpdated: lastUpdated,
                source: source,
                status: status,
                userId: userId,
                embedded: embedded,
                links: links
            )
        )
    }
}
