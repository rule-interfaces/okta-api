public import Okta_Calls_1

extension Okta.Path.Api.V1.DevicesStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let deviceId: String
    }
}

extension Okta.Path.Api.V1.DevicesStep {
    public var lifecycle: Okta.Path.Api.V1.DevicesStep.Lifecycle { .init(contract: contract, deviceId: deviceId) }
}
