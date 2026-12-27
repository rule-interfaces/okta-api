public import HTTP
public import HTTP_Router_Reply
public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public struct Csrs: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public var csrs: Okta.Path.Api.V1.AppsStep.Credentials.Csrs { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.Csrs {
    public func list() async throws(Okta.Failure) -> [Okta.Csr] { try await self.contract.api.v1.apps.credentials.csrs.list(appId: self.appId) }

    public func create(subject: Okta.CsrMetadataSubject? = nil, subjectAltNames: Okta.CsrMetadataSubjectAltNames? = nil) async throws(Okta.Failure) -> Okta.Csr {
        try await self.contract.api.v1.apps.credentials.csrs.create(
            appId: self.appId,
            OktaContracts1.Api.V1.Apps.Credentials.Csrs.Request.Create(subject: subject, subjectAltNames: subjectAltNames)
        ).body
    }

    public func createReply(
        subject: Okta.CsrMetadataSubject? = nil,
        subjectAltNames: Okta.CsrMetadataSubjectAltNames? = nil
    ) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.CreateHeaders, Okta.Csr> {
        try await self.contract.api.v1.apps.credentials.csrs.create(appId: self.appId, OktaContracts1.Api.V1.Apps.Credentials.Csrs.Request.Create(subject: subject, subjectAltNames: subjectAltNames))
    }
}
