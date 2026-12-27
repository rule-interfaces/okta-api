public import Okta_Calls_1

extension Okta.Path {
    public struct Security: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path {
    public var security: Okta.Path.Security { .init(contract: contract) }
}
