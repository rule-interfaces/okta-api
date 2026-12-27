import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Sso.Saml {
    public struct Metadata: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Sso.Saml {
    public var metadata: Okta.Path.Api.V1.AppsStep.Sso.Saml.Metadata { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Sso.Saml.Metadata {
    public func get(kid: String) async throws(Okta.Failure) -> String {
        try await self.contract.api.v1.apps.sso.saml.metadata.get(appId: self.appId, OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata.Request.GetQuery(kid: kid))
    }
}
