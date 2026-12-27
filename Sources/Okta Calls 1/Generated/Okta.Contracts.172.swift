public import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport {
    public struct CasesStep: Sendable {
        package let contract: OktaContracts.API
        package let caseNumber: String
    }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport {
    public func cases(_ caseNumber: String) -> Okta.Path.Api.V1.Org.Privacy.OktaSupport.CasesStep { .init(contract: contract, caseNumber: caseNumber) }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport.CasesStep {
    public func update(
        caseNumber: String? = nil,
        impersonation: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.Impersonation? = nil,
        selfAssigned: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.SelfAssigned? = nil,
        subject: String? = nil
    ) async throws(Okta.Failure) -> Okta.OktaSupportCase {
        try await self.contract.api.v1.org.privacy.oktaSupport.casesValue.update(
            caseNumber: self.caseNumber,
            OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update(caseNumber: caseNumber, impersonation: impersonation, selfAssigned: selfAssigned, subject: subject)
        )
    }
}
