public import Okta_Calls_1

extension Okta.Path.Api.V1.LogStreamsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let logStreamId: String
    }
}

extension Okta.Path.Api.V1.LogStreamsStep {
    public var lifecycle: Okta.Path.Api.V1.LogStreamsStep.Lifecycle { .init(contract: contract, logStreamId: logStreamId) }
}
