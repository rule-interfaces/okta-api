import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultApp: Hashable, Sendable, JSON.Coded {
        @Named("appInstanceId")
        public var appInstanceId: String?
        @Named("appLinkName")
        public var appLinkName: String?
        @Named("classicApplicationUri")
        public var classicApplicationUri: String?

        public init(appInstanceId: String? = nil, appLinkName: String? = nil, classicApplicationUri: String? = nil) {
            self.appInstanceId = appInstanceId
            self.appLinkName = appLinkName
            self.classicApplicationUri = classicApplicationUri
        }
    }
}
