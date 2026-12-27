public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public struct JwksStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let keyId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public func jwks(_ keyId: String) -> Okta.Path.Api.V1.AppsStep.Credentials.JwksStep { .init(contract: contract, appId: appId, keyId: keyId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.JwksStep {
    public func get() async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply.Get {
        try await self.contract.api.v1.apps.credentials.jwks.get(appId: self.appId, keyId: self.keyId)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apps.credentials.jwks.delete(appId: self.appId, keyId: self.keyId) }
}
