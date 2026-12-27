public import Okta_Calls_1

extension Okta.Path.PrivilegedAccess {
    public struct Api: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.PrivilegedAccess {
    public var api: Okta.Path.PrivilegedAccess.Api { .init(contract: contract) }
}
