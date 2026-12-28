public import Coder
public import IETF_RFC_3339
public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct TrustedOriginsStep: Sendable {
        package let contract: OktaContracts.API
        package let trustedOriginId: String
    }
}

extension Okta.Path.Api.V1 {
    public func trustedOrigins(_ trustedOriginId: String) -> Okta.Path.Api.V1.TrustedOriginsStep { .init(contract: contract, trustedOriginId: trustedOriginId) }
}

extension Okta.Path.Api.V1.TrustedOriginsStep {
    public func get() async throws(Okta.Failure) -> Okta.TrustedOrigin { try await self.contract.api.v1.trustedOrigins.get(trustedOriginId: self.trustedOriginId) }

    public func replace(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBy: String? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBy: String? = nil,
        name: String? = nil,
        origin: String? = nil,
        scopes: [Okta.TrustedOriginScope]? = nil,
        status: OktaContracts5.Api.V1.TrustedOrigins.Request.Replace.Status? = nil,
        links: Okta.LinksSelfAndLifecycle? = nil
    ) async throws(Okta.Failure) -> Okta.TrustedOrigin {
        try await self.contract.api.v1.trustedOrigins.replace(
            trustedOriginId: self.trustedOriginId,
            OktaContracts5.Api.V1.TrustedOrigins.Request.Replace(
                created: created,
                createdBy: createdBy,
                id: id,
                lastUpdated: lastUpdated,
                lastUpdatedBy: lastUpdatedBy,
                name: name,
                origin: origin,
                scopes: scopes,
                status: status,
                links: links
            )
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.trustedOrigins.delete(trustedOriginId: self.trustedOriginId) }
}
