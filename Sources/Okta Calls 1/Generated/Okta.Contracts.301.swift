public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let policyId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep {
    public var lifecycle: Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.Lifecycle { .init(contract: contract, authServerId: authServerId, policyId: policyId) }
}
