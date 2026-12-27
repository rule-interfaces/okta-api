public import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct DeviceAssurances: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var deviceAssurances: Okta.Path.Api.V1.DeviceAssurances { .init(contract: contract) }
}

extension Okta.Path.Api.V1.DeviceAssurances {
    public func list() async throws(Okta.Failure) -> [OktaContracts2.Api.V1.DeviceAssurances.Reply.List] { try await self.contract.api.v1.deviceAssurances.list() }

    public func create(_ request: OktaContracts2.Api.V1.DeviceAssurances.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts2.Api.V1.DeviceAssurances.Reply.Create {
        try await self.contract.api.v1.deviceAssurances.create(request)
    }
}
