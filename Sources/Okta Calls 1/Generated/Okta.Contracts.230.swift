import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public struct KeysStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let keyId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public func keys(_ keyId: String) -> Okta.Path.Api.V1.AppsStep.Credentials.KeysStep { .init(contract: contract, appId: appId, keyId: keyId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.KeysStep {
    public func get() async throws(Okta.Failure) -> Okta.JsonWebKey { try await self.contract.api.v1.apps.credentials.keys.get(appId: self.appId, keyId: self.keyId) }

    public func clone(targetAid: String) async throws(Okta.Failure) -> Okta.JsonWebKey {
        try await self.contract.api.v1.apps.credentials.keys.clone(appId: self.appId, keyId: self.keyId, OktaContracts1.Api.V1.Apps.Credentials.Keys.Request.CloneQuery(targetAid: targetAid))
    }
}
