public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.UsersStep.Lifecycle.Activate { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle.Activate {
    public func callAsFunction(sendEmail: Bool? = nil) async throws(Okta.Failure) -> Okta.UserActivationToken {
        try await self.contract.api.v1.users.lifecycle.activate(userId: self.userId, OktaContracts5.Api.V1.Users.Lifecycle.Activate.RequestValues.CallAsFunctionQuery(sendEmail: sendEmail))
    }
}
