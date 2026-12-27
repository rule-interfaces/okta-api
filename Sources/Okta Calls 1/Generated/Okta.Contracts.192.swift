public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Ssf: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var ssf: Okta.Path.Api.V1.Ssf { .init(contract: contract) }
}
