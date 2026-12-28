public import Okta_Calls_1

extension Okta.Path.Api.V1.IdpsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep {
    public var lifecycle: Okta.Path.Api.V1.IdpsStep.Lifecycle { .init(contract: contract, idpId: idpId) }
}
