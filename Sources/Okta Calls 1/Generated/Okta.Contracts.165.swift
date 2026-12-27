import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Org.Privacy.OktaCommunication {
    public struct OptIn: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaCommunication {
    public var optIn: Okta.Path.Api.V1.Org.Privacy.OktaCommunication.OptIn { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaCommunication.OptIn {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.OrgOktaCommunicationSetting { try await self.contract.api.v1.org.privacy.oktaCommunication.optIn() }
}
