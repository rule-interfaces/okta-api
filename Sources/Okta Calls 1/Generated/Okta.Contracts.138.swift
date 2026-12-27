import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Meta.Schemas {
    public struct LogStreamStep: Sendable {
        package let contract: OktaContracts.API
        package let logStreamType: String
    }
}

extension Okta.Path.Api.V1.Meta.Schemas {
    public func logStream(_ logStreamType: String) -> Okta.Path.Api.V1.Meta.Schemas.LogStreamStep { .init(contract: contract, logStreamType: logStreamType) }
}

extension Okta.Path.Api.V1.Meta.Schemas.LogStreamStep {
    public func get() async throws(Okta.Failure) -> Okta.LogStreamSchema { try await self.contract.api.v1.meta.schemas.logStream.get(logStreamType: self.logStreamType) }
}
