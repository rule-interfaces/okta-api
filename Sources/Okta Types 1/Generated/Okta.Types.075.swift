import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoAssignAdminAppSetting: Hashable, Sendable, JSON.Coded {
        @Named("autoAssignAdminAppSetting")
        public var autoAssignAdminAppSetting: Bool?

        public init(autoAssignAdminAppSetting: Bool? = nil) {
            self.autoAssignAdminAppSetting = autoAssignAdminAppSetting
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientPrivilegesSetting: Hashable, Sendable, JSON.Coded {
        @Named("clientPrivilegesSetting")
        public var clientPrivilegesSetting: Bool?

        public init(clientPrivilegesSetting: Bool? = nil) {
            self.clientPrivilegesSetting = clientPrivilegesSetting
        }
    }
}
