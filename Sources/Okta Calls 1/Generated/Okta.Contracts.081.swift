public import HTTP
public import HTTP_Router_Reply
public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.Dr {
    public struct StatusStep: Sendable {
        package let contract: OktaContracts.API
        package let domain: String
    }
}

extension Okta.Path.Api.V1.Dr {
    public func status(_ domain: String) -> Okta.Path.Api.V1.Dr.StatusStep { .init(contract: contract, domain: domain) }
}

extension Okta.Path.Api.V1.Dr.StatusStep {
    public func get() async throws(Okta.Failure) -> OktaContracts3.Api.V1.Dr.Status.Reply.GetDomain { try await self.contract.api.v1.dr.status.get(domain: self.domain).body }

    public func getReply() async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts3.Api.V1.Dr.Status.Reply.GetDomainHeaders, OktaContracts3.Api.V1.Dr.Status.Reply.GetDomain> {
        try await self.contract.api.v1.dr.status.get(domain: self.domain)
    }
}
