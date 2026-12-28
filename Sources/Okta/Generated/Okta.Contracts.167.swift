public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.Factors {
    public struct Catalog: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Factors {
    public var catalog: Okta.Path.Api.V1.UsersStep.Factors.Catalog { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Factors.Catalog {
    public func list() async throws(Okta.Failure) -> [Okta.UserFactorSupported] { try await self.contract.api.v1.users.factors.catalog.list(userId: self.userId) }
}
