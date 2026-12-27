import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.DevicePostureChecks {
    public struct Default: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.DevicePostureChecks {
    public var `default`: Okta.Path.Api.V1.DevicePostureChecks.Default { .init(contract: contract) }
}

extension Okta.Path.Api.V1.DevicePostureChecks.Default {
    public func list() async throws(Okta.Failure) -> [Okta.DevicePostureCheck] { try await self.contract.api.v1.devicePostureChecks.`default`.list() }
}
