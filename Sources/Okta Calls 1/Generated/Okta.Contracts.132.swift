import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Meta.Schemas {
    public struct LogStream: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Meta.Schemas {
    public var logStream: Okta.Path.Api.V1.Meta.Schemas.LogStream { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Meta.Schemas.LogStream {
    public func list() async throws(Okta.Failure) -> [Okta.LogStreamSchema] { try await self.contract.api.v1.meta.schemas.logStream.list() }
}
