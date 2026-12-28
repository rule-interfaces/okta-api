public import Okta_Calls_1

extension Okta.Path.Api.V1.SessionsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let sessionId: String
    }
}

extension Okta.Path.Api.V1.SessionsStep {
    public var lifecycle: Okta.Path.Api.V1.SessionsStep.Lifecycle { .init(contract: contract, sessionId: sessionId) }
}
