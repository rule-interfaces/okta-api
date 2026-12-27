public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupPushMapping: Hashable, Sendable, JSON.Coded {
        @Named("appConfig")
        public var appConfig: Okta.AppConfigActiveDirectory?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("errorSummary")
        public var errorSummary: String?
        public var id: String?
        @Named("lastPush")
        public var lastPush: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sourceGroupId")
        public var sourceGroupId: String?
        public var status: Okta.GroupPushMapping.Status?
        @Named("targetGroupId")
        public var targetGroupId: String?
        @Named("_links")
        public var links: Okta.GroupPushMappingLinks?

        public init(
            appConfig: Okta.AppConfigActiveDirectory? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errorSummary: String? = nil,
            id: String? = nil,
            lastPush: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sourceGroupId: String? = nil,
            status: Okta.GroupPushMapping.Status? = nil,
            targetGroupId: String? = nil,
            links: Okta.GroupPushMappingLinks? = nil
        ) {
            self.appConfig = appConfig
            self.created = created
            self.errorSummary = errorSummary
            self.id = id
            self.lastPush = lastPush
            self.lastUpdated = lastUpdated
            self.sourceGroupId = sourceGroupId
            self.status = status
            self.targetGroupId = targetGroupId
            self.links = links
        }
    }
}

extension Okta.GroupPushMapping.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ERROR": .error
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .error: "ERROR"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.GroupPushMapping {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case error
        case inactive
        case other(String)
    }
}
