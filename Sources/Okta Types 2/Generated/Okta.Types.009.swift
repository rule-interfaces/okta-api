import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitiesObject: Hashable, Sendable, JSON.Coded {
        public var create: Okta.CapabilitiesCreateObject?
        public var update: Okta.CapabilitiesUpdateObject?

        public init(create: Okta.CapabilitiesCreateObject? = nil, update: Okta.CapabilitiesUpdateObject? = nil) {
            self.create = create
            self.update = update
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitiesInboundProvisioningObject: Hashable, Sendable, JSON.Coded {
        @Named("importRules")
        public var importRules: Okta.CapabilitiesImportRulesObject
        @Named("importSettings")
        public var importSettings: Okta.CapabilitiesImportSettingsObject

        public init(importRules: Okta.CapabilitiesImportRulesObject, importSettings: Okta.CapabilitiesImportSettingsObject) {
            self.importRules = importRules
            self.importSettings = importSettings
        }
    }
}
