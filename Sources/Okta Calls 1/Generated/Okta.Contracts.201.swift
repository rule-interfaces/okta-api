public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Threats {
    public struct Configuration: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Threats {
    public var configuration: Okta.Path.Api.V1.Threats.Configuration { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Threats.Configuration {
    public func get() async throws(Okta.Failure) -> Okta.ThreatInsightConfiguration { try await self.contract.api.v1.threats.configuration.get() }

    public func create(
        action: OktaContracts5.Api.V1.Threats.Configuration.Request.Create.Action,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        excludeZones: [String]? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.ThreatInsightConfiguration {
        try await self.contract.api.v1.threats.configuration.create(
            OktaContracts5.Api.V1.Threats.Configuration.Request.Create(action: action, created: created, excludeZones: excludeZones, lastUpdated: lastUpdated, links: links)
        )
    }
}
