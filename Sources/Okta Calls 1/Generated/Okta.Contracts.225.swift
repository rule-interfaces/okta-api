public import Byte
import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.AppsStep.Credentials.CsrsStep.Lifecycle {
    public struct Publish: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let csrId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.CsrsStep.Lifecycle {
    public var publish: Okta.Path.Api.V1.AppsStep.Credentials.CsrsStep.Lifecycle.Publish { .init(contract: contract, appId: appId, csrId: csrId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.CsrsStep.Lifecycle.Publish {
    public func callAsFunction(_ request: [Byte]) async throws(Okta.Failure) -> Okta.JsonWebKey {
        try await self.contract.api.v1.apps.credentials.csrs.lifecycle.publish(appId: self.appId, csrId: self.csrId, request)
    }

    public func pkixCert(_ request: [Byte]) async throws(Okta.Failure) -> Okta.JsonWebKey {
        try await self.contract.api.v1.apps.credentials.csrs.lifecycle.publish.pkixCert(appId: self.appId, csrId: self.csrId, request)
    }

    public func pemFile(_ request: [Byte]) async throws(Okta.Failure) -> Okta.JsonWebKey {
        try await self.contract.api.v1.apps.credentials.csrs.lifecycle.publish.pemFile(appId: self.appId, csrId: self.csrId, request)
    }
}
