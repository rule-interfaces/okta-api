public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamSettingsSplunk: Hashable, Sendable, JSON.Coded {
        public var edition: Okta.LogStreamSettingsSplunk.Edition
        public var host: String
        public var token: String

        public init(edition: Okta.LogStreamSettingsSplunk.Edition, host: String, token: String) {
            self.edition = edition
            self.host = host
            self.token = token
        }
    }
}

extension Okta.LogStreamSettingsSplunk.Edition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "aws_govcloud": .awsGovcloud
            case "gcp": .gcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .awsGovcloud: "aws_govcloud"
        case .gcp: "gcp"
        case .other(let value): value
        }
    }
}

extension Okta.LogStreamSettingsSplunk {
    public enum Edition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case awsGovcloud
        case gcp
        case other(String)
    }
}
