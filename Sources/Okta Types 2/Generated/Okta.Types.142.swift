public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitiesImportSettingsObject: Hashable, Sendable, JSON.Coded {
        public var schedule: Okta.ImportScheduleObject?
        public var username: Okta.ImportUsernameObject?

        public init(schedule: Okta.ImportScheduleObject? = nil, username: Okta.ImportUsernameObject? = nil) {
            self.schedule = schedule
            self.username = username
        }
    }
}
