public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct Authenticators: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var authenticators: Okta.Path.Api.V1.Authenticators { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Authenticators {
    public func list() async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Authenticators.Reply.List] { try await self.contract.api.v1.authenticators.list() }

    public func create(
        _ query: OktaContracts1.Api.V1.Authenticators.Request.CreateQuery,
        _ request: OktaContracts1.Api.V1.Authenticators.Request.Create
    ) async throws(Okta.Failure) -> Okta.AuthenticatorBase {
        try await self.contract.api.v1.authenticators.create(query, request)
    }
}
