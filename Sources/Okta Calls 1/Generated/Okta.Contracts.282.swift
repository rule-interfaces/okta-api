import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep.Credentials.Lifecycle {
    public struct KeyRotate: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Credentials.Lifecycle {
    public var keyRotate: Okta.Path.Api.V1.AuthorizationServersStep.Credentials.Lifecycle.KeyRotate { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Credentials.Lifecycle.KeyRotate {
    public func callAsFunction(use: String? = nil) async throws(Okta.Failure) -> [Okta.AuthorizationServerJsonWebKey] {
        try await self.contract.api.v1.authorizationServers.credentials.lifecycle.keyRotate(
            authServerId: self.authServerId,
            OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate.RequestValues.CallAsFunction(use: use)
        )
    }
}
