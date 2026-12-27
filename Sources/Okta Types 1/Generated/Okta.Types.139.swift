import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomizablePage: Hashable, Sendable, JSON.Coded {
        @Named("pageContent")
        public var pageContent: String?

        public init(pageContent: String? = nil) {
            self.pageContent = pageContent
        }
    }
}
