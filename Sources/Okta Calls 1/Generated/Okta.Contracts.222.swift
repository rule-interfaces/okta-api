public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public struct Secrets: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public var secrets: Okta.Path.Api.V1.AppsStep.Credentials.Secrets { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.Secrets {
    public func list() async throws(Okta.Failure) -> [Okta.OAuth2ClientSecret] { try await self.contract.api.v1.apps.credentials.secrets.list(appId: self.appId) }

    public func create(clientSecret: String? = nil, status: OktaContracts1.Api.V1.Apps.Credentials.Secrets.Request.Create.Status? = nil) async throws(Okta.Failure) -> Okta.OAuth2ClientSecret {
        try await self.contract.api.v1.apps.credentials.secrets.create(appId: self.appId, OktaContracts1.Api.V1.Apps.Credentials.Secrets.Request.Create(clientSecret: clientSecret, status: status))
    }
}
