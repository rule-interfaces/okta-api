public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct LogStreams: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var logStreams: Okta.Path.Api.V1.LogStreams { .init(contract: contract) }
}

extension Okta.Path.Api.V1.LogStreams {
    public func list(after: String? = nil, limit: Int64? = nil, filter: String? = nil) async throws(Okta.Failure) -> [OktaContracts4.Api.V1.LogStreams.Reply.List] {
        try await self.contract.api.v1.logStreams.list(OktaContracts4.Api.V1.LogStreams.Request.ListQuery(after: after, limit: limit, filter: filter))
    }

    public func create(_ request: OktaContracts4.Api.V1.LogStreams.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts4.Api.V1.LogStreams.Reply.Create {
        try await self.contract.api.v1.logStreams.create(request)
    }
}
