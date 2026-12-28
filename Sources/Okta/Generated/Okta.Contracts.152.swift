public import Okta_Calls_1

extension Okta.Path.Api.V1.TrustedOriginsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let trustedOriginId: String
    }
}

extension Okta.Path.Api.V1.TrustedOriginsStep {
    public var lifecycle: Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle { .init(contract: contract, trustedOriginId: trustedOriginId) }
}
