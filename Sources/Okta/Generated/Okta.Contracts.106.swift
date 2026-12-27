public import Okta_Calls_1

extension Okta.Path.Api.V1.IdpsStep.UsersStep {
    public struct Credentials: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
        package let userId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.UsersStep {
    public var credentials: Okta.Path.Api.V1.IdpsStep.UsersStep.Credentials { .init(contract: contract, idpId: idpId, userId: userId) }
}
