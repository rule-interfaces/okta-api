public import Okta_Calls_1

extension Okta.Path.Security.Api {
    public struct V1: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Security.Api {
    public var v1: Okta.Path.Security.Api.V1 { .init(contract: contract) }
}
