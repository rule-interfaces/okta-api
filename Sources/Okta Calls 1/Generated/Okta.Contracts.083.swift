public import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct EmailServers: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var emailServers: Okta.Path.Api.V1.EmailServers { .init(contract: contract) }
}

extension Okta.Path.Api.V1.EmailServers {
    public func get() async throws(Okta.Failure) -> Okta.EmailServerListResponse { try await self.contract.api.v1.emailServers.get() }

    public func create(_ request: OktaContracts3.Api.V1.EmailServers.Request.CreateBody) async throws(Okta.Failure) -> Okta.BaseEmailServer {
        try await self.contract.api.v1.emailServers.create(request)
    }
}
