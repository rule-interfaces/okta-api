public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct RateLimitSettings: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var rateLimitSettings: Okta.Path.Api.V1.RateLimitSettings { .init(contract: contract) }
}
