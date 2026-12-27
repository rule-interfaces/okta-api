public import Okta_Calls_1

extension Okta.Path {
    public struct PrivilegedAccess: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path {
    public var privilegedAccess: Okta.Path.PrivilegedAccess { .init(contract: contract) }
}
