public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Threats: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var threats: Okta.Path.Api.V1.Threats { .init(contract: contract) }
}
