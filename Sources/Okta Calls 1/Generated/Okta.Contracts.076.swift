public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Domains: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var domains: Okta.Path.Api.V1.Domains { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Domains {
    public func get() async throws(Okta.Failure) -> Okta.DomainListResponse { try await self.contract.api.v1.domains.get() }

    public func create(certificateSourceType: OktaContracts3.Api.V1.Domains.Request.Create.CertificateSourceType, domain: String) async throws(Okta.Failure) -> Okta.DomainResponse {
        try await self.contract.api.v1.domains.create(OktaContracts3.Api.V1.Domains.Request.Create(certificateSourceType: certificateSourceType, domain: domain))
    }
}
