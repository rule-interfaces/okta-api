public import Okta_Types

extension Okta {
    public struct Path: Sendable {
        package let contract: OktaContracts.API

        public init(_ api: OktaContracts.API) { contract = api }
    }
}

extension Okta.Path {
    public struct WellKnown: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path {
    public var wellKnown: Okta.Path.WellKnown { .init(contract: contract) }
}
