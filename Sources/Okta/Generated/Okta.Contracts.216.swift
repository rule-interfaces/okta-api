public import Okta_Calls_1
public import Okta_Contracts_6
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct ZonesStep: Sendable {
        package let contract: OktaContracts.API
        package let zoneId: String
    }
}

extension Okta.Path.Api.V1 {
    public func zones(_ zoneId: String) -> Okta.Path.Api.V1.ZonesStep { .init(contract: contract, zoneId: zoneId) }
}

extension Okta.Path.Api.V1.ZonesStep {
    public func get() async throws(Okta.Failure) -> OktaContracts6.Api.V1.Zones.Reply.Get { try await self.contract.api.v1.zones.get(zoneId: self.zoneId) }

    public func replace(_ request: OktaContracts6.Api.V1.Zones.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts6.Api.V1.Zones.Reply.Replace {
        try await self.contract.api.v1.zones.replace(zoneId: self.zoneId, request)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.zones.delete(zoneId: self.zoneId) }
}
