public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Dr: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var dr: Okta.Path.Api.V1.Dr { .init(contract: contract) }
}
