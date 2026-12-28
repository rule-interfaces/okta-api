public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct DeviceAssurancesStep: Sendable {
        package let contract: OktaContracts.API
        package let deviceAssuranceId: String
    }
}

extension Okta.Path.Api.V1 {
    public func deviceAssurances(_ deviceAssuranceId: String) -> Okta.Path.Api.V1.DeviceAssurancesStep { .init(contract: contract, deviceAssuranceId: deviceAssuranceId) }
}

extension Okta.Path.Api.V1.DeviceAssurancesStep {
    public func get() async throws(Okta.Failure) -> OktaContracts2.Api.V1.DeviceAssurances.Reply.Get { try await self.contract.api.v1.deviceAssurances.get(deviceAssuranceId: self.deviceAssuranceId) }

    public func replace(_ request: OktaContracts2.Api.V1.DeviceAssurances.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts2.Api.V1.DeviceAssurances.Reply.Replace {
        try await self.contract.api.v1.deviceAssurances.replace(deviceAssuranceId: self.deviceAssuranceId, request)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.deviceAssurances.delete(deviceAssuranceId: self.deviceAssuranceId) }
}
