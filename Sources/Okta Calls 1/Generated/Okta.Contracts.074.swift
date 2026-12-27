public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Devices: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var devices: Okta.Path.Api.V1.Devices { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Devices {
    public func list(
        after: String? = nil,
        limit: Int64? = nil,
        search: String? = nil,
        expand: OktaContracts3.Api.V1.Devices.Request.ListQuery.Expand? = nil
    ) async throws(Okta.Failure) -> [Okta.DeviceList] {
        try await self.contract.api.v1.devices.list(OktaContracts3.Api.V1.Devices.Request.ListQuery(after: after, limit: limit, search: search, expand: expand))
    }
}
