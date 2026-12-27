public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct Captchas: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var captchas: Okta.Path.Api.V1.Captchas { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Captchas {
    public func list() async throws(Okta.Failure) -> [Okta.CAPTCHAInstance] { try await self.contract.api.v1.captchas.list() }

    public func create(
        id: String? = nil,
        name: String? = nil,
        secretKey: String? = nil,
        siteKey: String? = nil,
        type: OktaContracts2.Api.V1.Captchas.Request.Create.TypeValue? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.CAPTCHAInstance {
        try await self.contract.api.v1.captchas.create(OktaContracts2.Api.V1.Captchas.Request.Create(id: id, name: name, secretKey: secretKey, siteKey: siteKey, type: type, links: links))
    }
}
