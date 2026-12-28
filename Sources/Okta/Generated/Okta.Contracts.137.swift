public import Okta_Calls_1

extension Okta.Path.Api.V1 {
    public struct RolesStep: Sendable {
        package let contract: OktaContracts.API
        package let roleRef: String
    }
}

extension Okta.Path.Api.V1 {
    public func roles(_ roleRef: String) -> Okta.Path.Api.V1.RolesStep { .init(contract: contract, roleRef: roleRef) }
}
