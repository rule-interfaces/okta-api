import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Ssf.Stream {
    public struct Status: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Ssf.Stream {
    public var status: Okta.Path.Api.V1.Ssf.Stream.Status { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Ssf.Stream.Status {
    public func get(streamId: String) async throws(Okta.Failure) -> Okta.StreamStatus {
        try await self.contract.api.v1.ssf.stream.status.get(OktaContracts5.Api.V1.Ssf.Stream.Status.Request.GetQuery(streamId: streamId))
    }
}
