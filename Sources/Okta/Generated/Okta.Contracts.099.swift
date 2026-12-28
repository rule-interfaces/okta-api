public import Okta_Calls_1

extension Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
        package let idpCsrId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep {
    public var lifecycle: Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep.Lifecycle { .init(contract: contract, idpId: idpId, idpCsrId: idpCsrId) }
}
