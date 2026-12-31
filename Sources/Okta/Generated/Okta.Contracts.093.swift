public import Okta_Calls_1

extension Okta.Path.Api.V1.IdpsStep {
    public struct Credentials: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep {
    public var credentials: Okta.Path.Api.V1.IdpsStep.Credentials { .init(contract: contract, idpId: idpId) }
}
