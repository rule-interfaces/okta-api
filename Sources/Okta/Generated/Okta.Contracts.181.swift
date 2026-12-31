public import Okta_Calls_1
import Okta_Contracts_5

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
    public func callAsFunction(sendEmail: Bool? = nil, prefer: String? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.users.lifecycle.deactivate(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues.CallAsFunctionQuery(sendEmail: sendEmail),
            OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues.CallAsFunctionHeaders(prefer: prefer)
        )
    }
}
