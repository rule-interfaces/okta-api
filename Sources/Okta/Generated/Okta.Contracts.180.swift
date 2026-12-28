public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.UsersStep.Lifecycle.Deactivate { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle.Deactivate {
    public func callAsFunction(
        _ query: OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues.CallAsFunctionQuery,
        _ headers: OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues.CallAsFunctionHeaders
    ) async throws(Okta.Failure) {
        try await self.contract.api.v1.users.lifecycle.deactivate(userId: self.userId, query, headers)
    }
}
