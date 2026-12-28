public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep {
    public struct Clients: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var clients: Okta.Path.Api.V1.UsersStep.Clients { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Clients {
    public func list() async throws(Okta.Failure) -> [Okta.OAuth2Client] { try await self.contract.api.v1.users.clients.list(userId: self.userId) }
}
