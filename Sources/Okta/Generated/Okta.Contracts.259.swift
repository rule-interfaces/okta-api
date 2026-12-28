public import Byte
public import Okta_Calls_1
public import Okta_Types

extension Okta.Path.Security.Api.V1 {
    public struct SecurityEvents: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Security.Api.V1 {
    public var securityEvents: Okta.Path.Security.Api.V1.SecurityEvents { .init(contract: contract) }
}

extension Okta.Path.Security.Api.V1.SecurityEvents {
    public func create(_ request: [Byte]) async throws(Okta.Failure) { try await self.contract.security.api.v1.securityEvents.create(request) }
}
