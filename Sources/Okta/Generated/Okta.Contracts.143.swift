public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct SessionsStep: Sendable {
        package let contract: OktaContracts.API
        package let sessionId: String
    }
}

extension Okta.Path.Api.V1 {
    public func sessions(_ sessionId: String) -> Okta.Path.Api.V1.SessionsStep { .init(contract: contract, sessionId: sessionId) }
}

extension Okta.Path.Api.V1.SessionsStep {
    public func get() async throws(Okta.Failure) -> Okta.Session { try await self.contract.api.v1.sessions.get(sessionId: self.sessionId) }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.sessions.delete(sessionId: self.sessionId) }
}
