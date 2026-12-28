public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct Idps: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var idps: Okta.Path.Api.V1.Idps { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Idps {
    public func list(
        q: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        type: OktaContracts4.Api.V1.Idps.Request.ListQuery.TypeValue? = nil
    ) async throws(Okta.Failure) -> [Okta.IdentityProvider] {
        try await self.contract.api.v1.idps.list(OktaContracts4.Api.V1.Idps.Request.ListQuery(q: q, after: after, limit: limit, type: type))
    }

    public func create(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        issuerMode: OktaContracts4.Api.V1.Idps.Request.Create.IssuerMode? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        policy: Okta.IdentityProviderPolicy? = nil,
        properties: Okta.IdentityProviderProperties? = nil,
        protocol: OktaContracts4.Api.V1.Idps.Request.Create.ProtocolValue? = nil,
        status: OktaContracts4.Api.V1.Idps.Request.Create.Status? = nil,
        type: OktaContracts4.Api.V1.Idps.Request.Create.TypeValue? = nil,
        links: OktaContracts4.Api.V1.Idps.Request.Create.Links? = nil
    ) async throws(Okta.Failure) -> Okta.IdentityProvider {
        try await self.contract.api.v1.idps.create(
            Self.createRequest(
                created: created,
                id: id,
                issuerMode: issuerMode,
                lastUpdated: lastUpdated,
                name: name,
                policy: policy,
                properties: properties,
                protocol: `protocol`,
                status: status,
                type: type,
                links: links
            )
        )
    }

    @inline(never)
    private static func createRequest(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        issuerMode: OktaContracts4.Api.V1.Idps.Request.Create.IssuerMode? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        policy: Okta.IdentityProviderPolicy? = nil,
        properties: Okta.IdentityProviderProperties? = nil,
        protocol: OktaContracts4.Api.V1.Idps.Request.Create.ProtocolValue? = nil,
        status: OktaContracts4.Api.V1.Idps.Request.Create.Status? = nil,
        type: OktaContracts4.Api.V1.Idps.Request.Create.TypeValue? = nil,
        links: OktaContracts4.Api.V1.Idps.Request.Create.Links? = nil
    ) -> OktaContracts4.Api.V1.Idps.Request.Create {
        OktaContracts4.Api.V1.Idps.Request.Create(
            created: created,
            id: id,
            issuerMode: issuerMode,
            lastUpdated: lastUpdated,
            name: name,
            policy: policy,
            properties: properties,
            protocol: `protocol`,
            status: status,
            type: type,
            links: links
        )
    }
}
