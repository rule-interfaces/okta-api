public import Okta_Contracts_6
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Zones: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var zones: Okta.Path.Api.V1.Zones { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Zones {
    public func list(after: String? = nil, limit: Int32? = nil, filter: String? = nil) async throws(Okta.Failure) -> [OktaContracts6.Api.V1.Zones.Reply.List] {
        try await self.contract.api.v1.zones.list(OktaContracts6.Api.V1.Zones.Request.ListQuery(after: after, limit: limit, filter: filter))
    }

    public func create(_ request: OktaContracts6.Api.V1.Zones.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts6.Api.V1.Zones.Reply.Create {
        try await self.contract.api.v1.zones.create(request)
    }
}
