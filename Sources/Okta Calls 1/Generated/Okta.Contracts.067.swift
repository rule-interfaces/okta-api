public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BotProtection {
    public struct Configuration: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.BotProtection {
    public var configuration: Okta.Path.Api.V1.BotProtection.Configuration { .init(contract: contract) }
}

extension Okta.Path.Api.V1.BotProtection.Configuration {
    public func get() async throws(Okta.Failure) -> Okta.BotProtectionConfiguration { try await self.contract.api.v1.botProtection.configuration.get() }

    public func create(
        level: OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.Level,
        mode: OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.Mode,
        enforcementType: String? = nil,
        supportedFlows: [OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.SupportedFlows]? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.BotProtectionConfiguration {
        try await self.contract.api.v1.botProtection.configuration.create(
            OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create(level: level, mode: mode, enforcementType: enforcementType, supportedFlows: supportedFlows, links: links)
        )
    }
}
