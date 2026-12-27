import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Org.Privacy.OktaCommunication {
    public struct OptOut: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaCommunication {
    public var optOut: Okta.Path.Api.V1.Org.Privacy.OktaCommunication.OptOut { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaCommunication.OptOut {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.OrgOktaCommunicationSetting { try await self.contract.api.v1.org.privacy.oktaCommunication.optOut() }
}
