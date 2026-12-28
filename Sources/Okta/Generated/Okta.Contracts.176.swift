public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep {
    public struct Groups: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var groups: Okta.Path.Api.V1.UsersStep.Groups { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Groups {
    public func list() async throws(Okta.Failure) -> [Okta.Group] { try await self.contract.api.v1.users.groups.list(userId: self.userId) }
}
