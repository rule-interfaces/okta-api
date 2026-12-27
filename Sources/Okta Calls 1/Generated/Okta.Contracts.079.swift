public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.Dr {
    public struct Failover: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Dr {
    public var failover: Okta.Path.Api.V1.Dr.Failover { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Dr.Failover {
    public func callAsFunction(_ request: OktaContracts3.Api.V1.Dr.Failover.RequestValues.CallAsFunctionBody) async throws(Okta.Failure) -> OktaContracts3.Api.V1.Dr.Failover.Reply.CallAsFunction {
        try await self.contract.api.v1.dr.failover(request)
    }
}
