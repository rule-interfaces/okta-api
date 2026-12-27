public import Okta_Types

extension Okta.Path.Api.V1.Org {
    public struct Factors: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org {
    public var factors: Okta.Path.Api.V1.Org.Factors { .init(contract: contract) }
}
