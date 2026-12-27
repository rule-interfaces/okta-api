public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep {
    public struct AppLinks: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var appLinks: Okta.Path.Api.V1.UsersStep.AppLinks { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.AppLinks {
    public func list() async throws(Okta.Failure) -> [Okta.AssignedAppLink] { try await self.contract.api.v1.users.appLinks.list(userId: self.userId) }
}
