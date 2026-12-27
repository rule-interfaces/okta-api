public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Credentials.JwksStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let keyId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.JwksStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.AppsStep.Credentials.JwksStep.Lifecycle.Deactivate { .init(contract: contract, appId: appId, keyId: keyId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.JwksStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Deactivate.Reply.CallAsFunction {
        try await self.contract.api.v1.apps.credentials.jwks.lifecycle.deactivate(appId: self.appId, keyId: self.keyId)
    }
}
