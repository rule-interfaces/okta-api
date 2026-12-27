public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct AppsStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1 {
    public func apps(_ appId: String) -> Okta.Path.Api.V1.AppsStep { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Reply.Get {
        try await self.contract.api.v1.apps.get(appId: self.appId, OktaContracts1.Api.V1.Apps.Request.GetQuery(expand: expand))
    }

    public func replace(_ request: OktaContracts1.Api.V1.Apps.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Reply.Replace {
        try await self.contract.api.v1.apps.replace(appId: self.appId, request)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apps.delete(appId: self.appId) }

    public func logo(file: HTTP.Body.Multipart.File) async throws(Okta.Failure) { try await self.contract.api.v1.apps.logo(appId: self.appId, OktaContracts1.Api.V1.Apps.Request.Logo(file: file)) }
}
