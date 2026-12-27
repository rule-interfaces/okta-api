import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep.Credentials {
    public struct KeysStep: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let keyId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Credentials {
    public func keys(_ keyId: String) -> Okta.Path.Api.V1.AuthorizationServersStep.Credentials.KeysStep { .init(contract: contract, authServerId: authServerId, keyId: keyId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Credentials.KeysStep {
    public func get() async throws(Okta.Failure) -> Okta.AuthorizationServerJsonWebKey {
        try await self.contract.api.v1.authorizationServers.credentials.keys.get(authServerId: self.authServerId, keyId: self.keyId)
    }
}
