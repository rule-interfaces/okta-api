import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let keyId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep.Lifecycle.Deactivate { .init(contract: contract, authServerId: authServerId, keyId: keyId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.OAuth2ResourceServerJsonWebKey {
        try await self.contract.api.v1.authorizationServers.resourceservercredentials.keys.lifecycle.deactivate(authServerId: self.authServerId, keyId: self.keyId)
    }
}
