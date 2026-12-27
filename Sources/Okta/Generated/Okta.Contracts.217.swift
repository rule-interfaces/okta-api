public import Okta_Calls_1
public import Okta_Contracts_6
public import Okta_Types

extension Okta.Path.Api.V1.ZonesStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let zoneId: String
    }
}

extension Okta.Path.Api.V1.ZonesStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.ZonesStep.Lifecycle.Activate { .init(contract: contract, zoneId: zoneId) }
}

extension Okta.Path.Api.V1.ZonesStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) -> OktaContracts6.Api.V1.Zones.Lifecycle.Activate.Reply.CallAsFunction {
        try await self.contract.api.v1.zones.lifecycle.activate(zoneId: self.zoneId)
    }
}
