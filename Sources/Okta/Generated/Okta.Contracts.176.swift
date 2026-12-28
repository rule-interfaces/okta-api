public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep {
    public struct Blocks: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var blocks: Okta.Path.Api.V1.UsersStep.Blocks { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Blocks {
    public func list() async throws(Okta.Failure) -> [Okta.UserBlock] { try await self.contract.api.v1.users.blocks.list(userId: self.userId) }
}
