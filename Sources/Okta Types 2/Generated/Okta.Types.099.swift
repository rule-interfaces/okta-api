public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamAws: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var status: Okta.LogStreamAws.Status
        public var type: Okta.LogStreamAws.TypeValue
        @Named("_links")
        public var links: Okta.LogStreamLinksSelfAndLifecycle
        public var settings: Okta.LogStreamSettingsAws

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            status: Okta.LogStreamAws.Status,
            type: Okta.LogStreamAws.TypeValue,
            links: Okta.LogStreamLinksSelfAndLifecycle,
            settings: Okta.LogStreamSettingsAws
        ) {
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.status = status
            self.type = type
            self.links = links
            self.settings = settings
        }
    }
}

extension Okta.LogStreamAws.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.LogStreamAws.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws_eventbridge": .awsEventbridge
            case "splunk_cloud_logstreaming": .splunkCloudLogstreaming
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsEventbridge: "aws_eventbridge"
        case .splunkCloudLogstreaming: "splunk_cloud_logstreaming"
        case .other(let value): value
        }
    }
}

extension Okta.LogStreamAws {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.LogStreamAws {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsEventbridge
        case splunkCloudLogstreaming
        case other(String)
    }
}
