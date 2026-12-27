public import Okta_Calls_1

extension Okta.Path.Security {
    public struct Api: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Security {
    public var api: Okta.Path.Security.Api { .init(contract: contract) }
}
