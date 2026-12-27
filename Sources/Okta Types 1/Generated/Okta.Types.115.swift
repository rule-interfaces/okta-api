import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitiesCreateObject: Hashable, Sendable, JSON.Coded {
        @Named("lifecycleCreate")
        public var lifecycleCreate: Okta.LifecycleCreateSettingObject?

        public init(lifecycleCreate: Okta.LifecycleCreateSettingObject? = nil) {
            self.lifecycleCreate = lifecycleCreate
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitiesUpdateObject: Hashable, Sendable, JSON.Coded {
        @Named("lifecycleDeactivate")
        public var lifecycleDeactivate: Okta.LifecycleDeactivateSettingObject?
        public var password: Okta.PasswordSettingObject?
        public var profile: Okta.ProfileSettingObject?

        public init(lifecycleDeactivate: Okta.LifecycleDeactivateSettingObject? = nil, password: Okta.PasswordSettingObject? = nil, profile: Okta.ProfileSettingObject? = nil) {
            self.lifecycleDeactivate = lifecycleDeactivate
            self.password = password
            self.profile = profile
        }
    }
}
