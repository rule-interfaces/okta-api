import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Mappings: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var mappings: Okta.Path.Api.V1.Mappings { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Mappings {
    public func list(after: String? = nil, limit: Int32? = nil, sourceId: String? = nil, targetId: String? = nil) async throws(Okta.Failure) -> [Okta.ListProfileMappings] {
        try await self.contract.api.v1.mappings.list(OktaContracts4.Api.V1.Mappings.Request.ListQuery(after: after, limit: limit, sourceId: sourceId, targetId: targetId))
    }
}
