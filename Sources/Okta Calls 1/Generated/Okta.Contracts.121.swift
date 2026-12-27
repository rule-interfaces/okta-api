import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Idps.Credentials {
    public struct Keys: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Idps.Credentials {
    public var keys: Okta.Path.Api.V1.Idps.Credentials.Keys { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Idps.Credentials.Keys {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> [Okta.IdPKeyCredential] {
        try await self.contract.api.v1.idps.credentials.keys.list(OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.ListQuery(after: after, limit: limit))
    }

    public func create(x5c: [String]) async throws(Okta.Failure) -> Okta.IdPKeyCredential {
        try await self.contract.api.v1.idps.credentials.keys.create(OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.Create(x5c: x5c))
    }
}
