public import Okta_Calls_1
public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.LogStreamsStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let logStreamId: String
    }
}

extension Okta.Path.Api.V1.LogStreamsStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.LogStreamsStep.Lifecycle.Activate { .init(contract: contract, logStreamId: logStreamId) }
}

extension Okta.Path.Api.V1.LogStreamsStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) -> OktaContracts4.Api.V1.LogStreams.Lifecycle.Activate.Reply.CallAsFunction {
        try await self.contract.api.v1.logStreams.lifecycle.activate(logStreamId: self.logStreamId)
    }
}
