import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep {
    public struct Tokens: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var tokens: Okta.Path.Api.V1.AppsStep.Tokens { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Tokens {
    public func list(expand: String? = nil, after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> [Okta.OAuth2RefreshToken] {
        try await self.contract.api.v1.apps.tokens.list(appId: self.appId, OktaContracts1.Api.V1.Apps.Tokens.Request.ListQuery(expand: expand, after: after, limit: limit))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apps.tokens.delete(appId: self.appId) }
}
