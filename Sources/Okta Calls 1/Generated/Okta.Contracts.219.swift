public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public struct Jwks: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public var jwks: Okta.Path.Api.V1.AppsStep.Credentials.Jwks { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.Jwks {
    public func list() async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply.List] { try await self.contract.api.v1.apps.credentials.jwks.list(appId: self.appId) }

    public func create(_ request: OktaContracts1.Api.V1.Apps.Credentials.Jwks.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply.Create {
        try await self.contract.api.v1.apps.credentials.jwks.create(appId: self.appId, request)
    }
}
