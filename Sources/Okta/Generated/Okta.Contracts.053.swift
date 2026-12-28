public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.DomainsStep {
    public struct Certificate: Sendable {
        package let contract: OktaContracts.API
        package let domainId: String
    }
}

extension Okta.Path.Api.V1.DomainsStep {
    public var certificate: Okta.Path.Api.V1.DomainsStep.Certificate { .init(contract: contract, domainId: domainId) }
}

extension Okta.Path.Api.V1.DomainsStep.Certificate {
    public func replace(certificate: String, certificateChain: String, privateKey: String) async throws(Okta.Failure) {
        try await self.contract.api.v1.domains.certificate.replace(
            domainId: self.domainId,
            OktaContracts3.Api.V1.Domains.Certificate.Request.Replace(certificate: certificate, certificateChain: certificateChain, privateKey: privateKey)
        )
    }
}
