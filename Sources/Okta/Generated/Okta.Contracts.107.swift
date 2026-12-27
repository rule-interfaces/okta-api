public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdpsStep.UsersStep.Credentials {
    public struct Tokens: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
        package let userId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.UsersStep.Credentials {
    public var tokens: Okta.Path.Api.V1.IdpsStep.UsersStep.Credentials.Tokens { .init(contract: contract, idpId: idpId, userId: userId) }
}

extension Okta.Path.Api.V1.IdpsStep.UsersStep.Credentials.Tokens {
    public func list() async throws(Okta.Failure) -> [Okta.SocialAuthToken] { try await self.contract.api.v1.idps.users.credentials.tokens.list(idpId: self.idpId, userId: self.userId) }
}
