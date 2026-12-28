public import Coder
public import IETF_RFC_3339
public import Okta_Calls_1
public import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct IdpsStep: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
    }
}

extension Okta.Path.Api.V1 {
    public func idps(_ idpId: String) -> Okta.Path.Api.V1.IdpsStep { .init(contract: contract, idpId: idpId) }
}

extension Okta.Path.Api.V1.IdpsStep {
    public func get() async throws(Okta.Failure) -> Okta.IdentityProvider { try await self.contract.api.v1.idps.get(idpId: self.idpId) }

    public func replace(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        issuerMode: OktaContracts4.Api.V1.Idps.Request.Replace.IssuerMode? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        policy: Okta.IdentityProviderPolicy? = nil,
        properties: Okta.IdentityProviderProperties? = nil,
        protocol: OktaContracts4.Api.V1.Idps.Request.Replace.ProtocolValue? = nil,
        status: OktaContracts4.Api.V1.Idps.Request.Replace.Status? = nil,
        type: OktaContracts4.Api.V1.Idps.Request.Replace.TypeValue? = nil,
        links: OktaContracts4.Api.V1.Idps.Request.Replace.Links? = nil
    ) async throws(Okta.Failure) -> Okta.IdentityProvider {
        try await self.contract.api.v1.idps.replace(
            idpId: self.idpId,
            Self.replaceRequest(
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
    private static func replaceRequest(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        issuerMode: OktaContracts4.Api.V1.Idps.Request.Replace.IssuerMode? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        policy: Okta.IdentityProviderPolicy? = nil,
        properties: Okta.IdentityProviderProperties? = nil,
        protocol: OktaContracts4.Api.V1.Idps.Request.Replace.ProtocolValue? = nil,
        status: OktaContracts4.Api.V1.Idps.Request.Replace.Status? = nil,
        type: OktaContracts4.Api.V1.Idps.Request.Replace.TypeValue? = nil,
        links: OktaContracts4.Api.V1.Idps.Request.Replace.Links? = nil
    ) -> OktaContracts4.Api.V1.Idps.Request.Replace {
        OktaContracts4.Api.V1.Idps.Request.Replace(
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

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.idps.delete(idpId: self.idpId) }
}
