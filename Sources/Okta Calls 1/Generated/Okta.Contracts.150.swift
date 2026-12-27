import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Org.Email.Bounces {
    public struct RemoveList: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Email.Bounces {
    public var removeList: Okta.Path.Api.V1.Org.Email.Bounces.RemoveList { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Email.Bounces.RemoveList {
    public func callAsFunction(emailAddresses: [String]? = nil) async throws(Okta.Failure) -> Okta.BouncesRemoveListResult {
        try await self.contract.api.v1.org.email.bounces.removeList(OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList.RequestValues.CallAsFunction(emailAddresses: emailAddresses))
    }
}
