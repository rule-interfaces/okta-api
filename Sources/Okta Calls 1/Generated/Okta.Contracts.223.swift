public import HTTP
public import HTTP_Router_Reply
public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public struct CsrsStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let csrId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public func csrs(_ csrId: String) -> Okta.Path.Api.V1.AppsStep.Credentials.CsrsStep { .init(contract: contract, appId: appId, csrId: csrId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.CsrsStep {
    public func get() async throws(Okta.Failure) -> Okta.Csr { try await self.contract.api.v1.apps.credentials.csrs.get(appId: self.appId, csrId: self.csrId).body }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apps.credentials.csrs.delete(appId: self.appId, csrId: self.csrId) }

    public func getReply() async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.GetHeaders, Okta.Csr> {
        try await self.contract.api.v1.apps.credentials.csrs.get(appId: self.appId, csrId: self.csrId)
    }
}
