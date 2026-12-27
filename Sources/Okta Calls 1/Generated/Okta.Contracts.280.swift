import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep.Credentials {
    public struct Keys: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Credentials {
    public var keys: Okta.Path.Api.V1.AuthorizationServersStep.Credentials.Keys { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Credentials.Keys {
    public func list() async throws(Okta.Failure) -> [Okta.AuthorizationServerJsonWebKey] {
        try await self.contract.api.v1.authorizationServers.credentials.keys.list(authServerId: self.authServerId)
    }
}
