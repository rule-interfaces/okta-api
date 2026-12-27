public import Okta_Calls_1
public import Okta_Contracts_6
public import Okta_Types

extension Okta.Path.Api.V1.ZonesStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let zoneId: String
    }
}

extension Okta.Path.Api.V1.ZonesStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.ZonesStep.Lifecycle.Deactivate { .init(contract: contract, zoneId: zoneId) }
}

extension Okta.Path.Api.V1.ZonesStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate.Reply.CallAsFunction {
        try await self.contract.api.v1.zones.lifecycle.deactivate(zoneId: self.zoneId)
    }
}
