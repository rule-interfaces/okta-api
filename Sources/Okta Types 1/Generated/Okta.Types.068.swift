public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamAwsPutSchema: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Okta.LogStreamAwsPutSchema.TypeValue
        public var settings: Okta.LogStreamSettingsAws

        public init(name: String, type: Okta.LogStreamAwsPutSchema.TypeValue, settings: Okta.LogStreamSettingsAws) {
            self.name = name
            self.type = type
            self.settings = settings
        }
    }
}

extension Okta.LogStreamAwsPutSchema.TypeValue {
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

extension Okta.LogStreamAwsPutSchema {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsEventbridge
        case splunkCloudLogstreaming
        case other(String)
    }
}
