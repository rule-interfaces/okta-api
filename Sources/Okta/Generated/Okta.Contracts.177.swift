public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep {
    public struct Idps: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var idps: Okta.Path.Api.V1.UsersStep.Idps { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Idps {
    public func list() async throws(Okta.Failure) -> [Okta.IdentityProvider] { try await self.contract.api.v1.users.idps.list(userId: self.userId) }
}
