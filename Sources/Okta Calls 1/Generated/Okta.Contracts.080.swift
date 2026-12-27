public import HTTP
public import HTTP_Router_Reply
public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.Dr {
    public struct Status: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Dr {
    public var status: Okta.Path.Api.V1.Dr.Status { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Dr.Status {
    public func get() async throws(Okta.Failure) -> OktaContracts3.Api.V1.Dr.Status.Reply.Get { try await self.contract.api.v1.dr.status.get().body }

    public func getReply() async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts3.Api.V1.Dr.Status.Reply.GetHeaders, OktaContracts3.Api.V1.Dr.Status.Reply.Get> {
        try await self.contract.api.v1.dr.status.get()
    }
}
