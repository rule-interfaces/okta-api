import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationVisibility: Hashable, Sendable, JSON.Coded {
        @Named("appLinks")
        public var appLinks: [String: Bool]?
        @Named("autoLaunch")
        public var autoLaunch: Bool?
        @Named("autoSubmitToolbar")
        public var autoSubmitToolbar: Bool?
        public var hide: Okta.ApplicationVisibilityHide?

        public init(appLinks: [String: Bool]? = nil, autoLaunch: Bool? = nil, autoSubmitToolbar: Bool? = nil, hide: Okta.ApplicationVisibilityHide? = nil) {
            self.appLinks = appLinks
            self.autoLaunch = autoLaunch
            self.autoSubmitToolbar = autoSubmitToolbar
            self.hide = hide
        }
    }
}
