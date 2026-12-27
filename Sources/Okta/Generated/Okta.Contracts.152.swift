public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let trustedOriginId: String
    }
}

extension Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle.Activate { .init(contract: contract, trustedOriginId: trustedOriginId) }
}

extension Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.TrustedOrigin { try await self.contract.api.v1.trustedOrigins.lifecycle.activate(trustedOriginId: self.trustedOriginId) }
}
