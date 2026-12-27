import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct DeviceIntegrations: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var deviceIntegrations: Okta.Path.Api.V1.DeviceIntegrations { .init(contract: contract) }
}

extension Okta.Path.Api.V1.DeviceIntegrations {
    public func list() async throws(Okta.Failure) -> [Okta.DeviceIntegrations] { try await self.contract.api.v1.deviceIntegrations.list() }
}
