public import Okta_Calls_1
public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct LogStreamsStep: Sendable {
        package let contract: OktaContracts.API
        package let logStreamId: String
    }
}

extension Okta.Path.Api.V1 {
    public func logStreams(_ logStreamId: String) -> Okta.Path.Api.V1.LogStreamsStep { .init(contract: contract, logStreamId: logStreamId) }
}

extension Okta.Path.Api.V1.LogStreamsStep {
    public func get() async throws(Okta.Failure) -> OktaContracts4.Api.V1.LogStreams.Reply.Get { try await self.contract.api.v1.logStreams.get(logStreamId: self.logStreamId) }

    public func replace(_ request: OktaContracts4.Api.V1.LogStreams.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts4.Api.V1.LogStreams.Reply.Replace {
        try await self.contract.api.v1.logStreams.replace(logStreamId: self.logStreamId, request)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.logStreams.delete(logStreamId: self.logStreamId) }
}
