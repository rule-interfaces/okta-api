public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamSettingsSplunkPut: Hashable, Sendable, JSON.Coded {
        public var edition: Okta.LogStreamSettingsSplunkPut.Edition
        public var host: String

        public init(edition: Okta.LogStreamSettingsSplunkPut.Edition, host: String) {
            self.edition = edition
            self.host = host
        }
    }
}

extension Okta.LogStreamSettingsSplunkPut.Edition {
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

extension Okta.LogStreamSettingsSplunkPut {
    public enum Edition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case awsGovcloud
        case gcp
        case other(String)
    }
}
