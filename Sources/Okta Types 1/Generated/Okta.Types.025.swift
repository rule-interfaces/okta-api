import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GracePeriodRequiredSoon: Hashable, Sendable, JSON.Coded {
        @Named("gracePeriodRequiredSoonCustomLinkLabel")
        public var gracePeriodRequiredSoonCustomLinkLabel: String?
        @Named("gracePeriodRequiredSoonCustomLinkUrl")
        public var gracePeriodRequiredSoonCustomLinkUrl: String?
        @Named("gracePeriodRequiredSoonDescription")
        public var gracePeriodRequiredSoonDescription: String?

        public init(gracePeriodRequiredSoonCustomLinkLabel: String? = nil, gracePeriodRequiredSoonCustomLinkUrl: String? = nil, gracePeriodRequiredSoonDescription: String? = nil) {
            self.gracePeriodRequiredSoonCustomLinkLabel = gracePeriodRequiredSoonCustomLinkLabel
            self.gracePeriodRequiredSoonCustomLinkUrl = gracePeriodRequiredSoonCustomLinkUrl
            self.gracePeriodRequiredSoonDescription = gracePeriodRequiredSoonDescription
        }
    }
}
