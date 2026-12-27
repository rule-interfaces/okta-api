import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials {
    public struct KeysStep: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let keyId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials {
    public func keys(_ keyId: String) -> Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep { .init(contract: contract, authServerId: authServerId, keyId: keyId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep {
    public func get() async throws(Okta.Failure) -> Okta.OAuth2ResourceServerJsonWebKey {
        try await self.contract.api.v1.authorizationServers.resourceservercredentials.keys.get(authServerId: self.authServerId, keyId: self.keyId)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.authorizationServers.resourceservercredentials.keys.delete(authServerId: self.authServerId, keyId: self.keyId) }
}
