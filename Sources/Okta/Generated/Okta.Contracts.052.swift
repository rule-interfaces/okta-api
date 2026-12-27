public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct DomainsStep: Sendable {
        package let contract: OktaContracts.API
        package let domainId: String
    }
}

extension Okta.Path.Api.V1 {
    public func domains(_ domainId: String) -> Okta.Path.Api.V1.DomainsStep { .init(contract: contract, domainId: domainId) }
}

extension Okta.Path.Api.V1.DomainsStep {
    public func get() async throws(Okta.Failure) -> Okta.DomainResponse { try await self.contract.api.v1.domains.get(domainId: self.domainId) }

    public func replace(brandId: String) async throws(Okta.Failure) -> Okta.DomainResponse {
        try await self.contract.api.v1.domains.replace(domainId: self.domainId, OktaContracts3.Api.V1.Domains.Request.Replace(brandId: brandId))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.domains.delete(domainId: self.domainId) }

    public func verify() async throws(Okta.Failure) -> Okta.DomainResponse { try await self.contract.api.v1.domains.verify(domainId: self.domainId) }
}
