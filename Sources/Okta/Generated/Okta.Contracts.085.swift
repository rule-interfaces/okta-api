public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public struct Sessions: Sendable {
        package let contract: OktaContracts.API
        package let identitySourceId: String
    }
}

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public var sessions: Okta.Path.Api.V1.IdentitySourcesStep.Sessions { .init(contract: contract, identitySourceId: identitySourceId) }
}

extension Okta.Path.Api.V1.IdentitySourcesStep.Sessions {
    public func list() async throws(Okta.Failure) -> [Okta.IdentitySourceSession] { try await self.contract.api.v1.identitySources.sessions.list(identitySourceId: self.identitySourceId) }

    public func create() async throws(Okta.Failure) -> Okta.IdentitySourceSession { try await self.contract.api.v1.identitySources.sessions.create(identitySourceId: self.identitySourceId) }
}
