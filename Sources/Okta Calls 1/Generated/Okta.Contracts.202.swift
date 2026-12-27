import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct TrustedOrigins: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var trustedOrigins: Okta.Path.Api.V1.TrustedOrigins { .init(contract: contract) }
}

extension Okta.Path.Api.V1.TrustedOrigins {
    public func list(q: String? = nil, filter: String? = nil, after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> [Okta.TrustedOrigin] {
        try await self.contract.api.v1.trustedOrigins.list(OktaContracts5.Api.V1.TrustedOrigins.Request.ListQuery(q: q, filter: filter, after: after, limit: limit))
    }

    public func create(name: String? = nil, origin: String? = nil, scopes: [Okta.TrustedOriginScope]? = nil) async throws(Okta.Failure) -> Okta.TrustedOrigin {
        try await self.contract.api.v1.trustedOrigins.create(OktaContracts5.Api.V1.TrustedOrigins.Request.Create(name: name, origin: origin, scopes: scopes))
    }
}
