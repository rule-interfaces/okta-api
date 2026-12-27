import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogDebugContext: Hashable, Sendable, JSON.Coded {
        @Named("debugData")
        public var debugData: JSON?

        public init(debugData: JSON? = nil) {
            self.debugData = debugData
        }
    }
}
