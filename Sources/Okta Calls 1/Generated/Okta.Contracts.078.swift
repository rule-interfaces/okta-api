public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.Dr {
    public struct Failback: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Dr {
    public var failback: Okta.Path.Api.V1.Dr.Failback { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Dr.Failback {
    public func callAsFunction(_ request: OktaContracts3.Api.V1.Dr.Failback.RequestValues.CallAsFunctionBody) async throws(Okta.Failure) -> OktaContracts3.Api.V1.Dr.Failback.Reply.CallAsFunction {
        try await self.contract.api.v1.dr.failback(request)
    }
}
