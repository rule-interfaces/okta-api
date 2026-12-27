public import Okta_Types

extension Okta.Path {
    public struct Api: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path {
    public var api: Okta.Path.Api { .init(contract: contract) }
}

extension Okta.Path.Api {
    public struct V1: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api {
    public var v1: Okta.Path.Api.V1 { .init(contract: contract) }
}
