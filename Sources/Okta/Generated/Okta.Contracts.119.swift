public import Okta_Calls_1

extension Okta.Path.Api.V1.PoliciesStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
    }
}

extension Okta.Path.Api.V1.PoliciesStep {
    public var lifecycle: Okta.Path.Api.V1.PoliciesStep.Lifecycle { .init(contract: contract, policyId: policyId) }
}
