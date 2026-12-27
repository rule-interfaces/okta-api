import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let keyId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep.Lifecycle.Activate { .init(contract: contract, authServerId: authServerId, keyId: keyId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.OAuth2ResourceServerJsonWebKey {
        try await self.contract.api.v1.authorizationServers.resourceservercredentials.keys.lifecycle.activate(authServerId: self.authServerId, keyId: self.keyId)
    }
}
