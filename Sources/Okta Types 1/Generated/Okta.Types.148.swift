import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallerContext: Hashable, Sendable, JSON.Coded {
        @Named("managedApp")
        public var managedApp: Bool?

        public init(managedApp: Bool? = nil) {
            self.managedApp = managedApp
        }
    }
}
