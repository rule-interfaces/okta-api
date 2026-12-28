public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.SessionsStep.Lifecycle {
    public struct Refresh: Sendable {
        package let contract: OktaContracts.API
        package let sessionId: String
    }
}

extension Okta.Path.Api.V1.SessionsStep.Lifecycle {
    public var refresh: Okta.Path.Api.V1.SessionsStep.Lifecycle.Refresh { .init(contract: contract, sessionId: sessionId) }
}

extension Okta.Path.Api.V1.SessionsStep.Lifecycle.Refresh {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.Session { try await self.contract.api.v1.sessions.lifecycle.refresh(sessionId: self.sessionId) }
}
