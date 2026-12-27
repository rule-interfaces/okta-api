public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoUpdateSchedule: Hashable, Sendable, JSON.Coded {
        public var cron: String?
        public var delay: Int64?
        public var duration: Int64?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timezone: String?

        public init(cron: String? = nil, delay: Int64? = nil, duration: Int64? = nil, lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, timezone: String? = nil) {
            self.cron = cron
            self.delay = delay
            self.duration = duration
            self.lastUpdated = lastUpdated
            self.timezone = timezone
        }
    }
}
