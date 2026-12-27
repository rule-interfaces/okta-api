import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationVisibilityHide: Hashable, Sendable, JSON.Coded {
        @Named("iOS")
        public var iOs: Bool?
        public var web: Bool?

        public init(iOs: Bool? = nil, web: Bool? = nil) {
            self.iOs = iOs
            self.web = web
        }
    }
}
