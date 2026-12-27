import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.Ssf.Stream {
    public struct Verification: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Ssf.Stream {
    public var verification: Okta.Path.Api.V1.Ssf.Stream.Verification { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Ssf.Stream.Verification {
    public func create(streamId: String, state: String? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.ssf.stream.verification.create(OktaContracts5.Api.V1.Ssf.Stream.Verification.Request.Create(streamId: streamId, state: state))
    }
}
