import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct AssociatedServers: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public var associatedServers: Okta.Path.Api.V1.AuthorizationServersStep.AssociatedServers { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.AssociatedServers {
    public func list(trusted: Bool? = nil, q: String? = nil, limit: Int32? = nil, after: String? = nil) async throws(Okta.Failure) -> [Okta.AuthorizationServer] {
        try await self.contract.api.v1.authorizationServers.associatedServers.list(
            authServerId: self.authServerId,
            OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Request.ListQuery(trusted: trusted, q: q, limit: limit, after: after)
        )
    }

    public func create(trusted: [String]? = nil) async throws(Okta.Failure) -> [Okta.AuthorizationServer] {
        try await self.contract.api.v1.authorizationServers.associatedServers.create(
            authServerId: self.authServerId,
            OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Request.Create(trusted: trusted)
        )
    }
}
