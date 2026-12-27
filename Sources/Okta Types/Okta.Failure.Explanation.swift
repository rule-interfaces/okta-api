import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("errorCode")
        public var code: Swift.String?
        @Named("errorSummary")
        public var summary: Swift.String?

        public init(code: Swift.String? = nil, summary: Swift.String? = nil) {
            self.code = code
            self.summary = summary
        }
    }
}
