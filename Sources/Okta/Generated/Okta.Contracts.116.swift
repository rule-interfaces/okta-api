public import Okta_Calls_1
public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.LogStreamsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let logStreamId: String
    }
}

extension Okta.Path.Api.V1.LogStreamsStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.LogStreamsStep.Lifecycle.Deactivate { .init(contract: contract, logStreamId: logStreamId) }
}

extension Okta.Path.Api.V1.LogStreamsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> OktaContracts4.Api.V1.LogStreams.Lifecycle.Deactivate.Reply.CallAsFunction {
        try await self.contract.api.v1.logStreams.lifecycle.deactivate(logStreamId: self.logStreamId)
    }
}
