public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let trustedOriginId: String
    }
}

extension Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle.Deactivate { .init(contract: contract, trustedOriginId: trustedOriginId) }
}

extension Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.TrustedOrigin { try await self.contract.api.v1.trustedOrigins.lifecycle.deactivate(trustedOriginId: self.trustedOriginId) }
}
