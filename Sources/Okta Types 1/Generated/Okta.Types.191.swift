import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamSettingsAws: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("eventSourceName")
        public var eventSourceName: String
        public var region: Okta.LogStreamSettingsAws.Region

        public init(accountId: String, eventSourceName: String, region: Okta.LogStreamSettingsAws.Region) {
            self.accountId = accountId
            self.eventSourceName = eventSourceName
            self.region = region
        }
    }
}

extension Okta.LogStreamSettingsAws.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ap-northeast-1": .apNortheast1
            case "ap-northeast-2": .apNortheast2
            case "ap-northeast-3": .apNortheast3
            case "ap-south-1": .apSouth1
            case "ap-southeast-1": .apSoutheast1
            case "ap-southeast-2": .apSoutheast2
            case "ca-central-1": .caCentral1
            case "eu-central-1": .euCentral1
            case "eu-north-1": .euNorth1
            case "eu-west-1": .euWest1
            case "eu-west-2": .euWest2
            case "eu-west-3": .euWest3
            case "sa-east-1": .saEast1
            case "us-east-1": .usEast1
            case "us-east-2": .usEast2
            case "us-west-1": .usWest1
            case "us-west-2": .usWest2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apNortheast1: "ap-northeast-1"
        case .apNortheast2: "ap-northeast-2"
        case .apNortheast3: "ap-northeast-3"
        case .apSouth1: "ap-south-1"
        case .apSoutheast1: "ap-southeast-1"
        case .apSoutheast2: "ap-southeast-2"
        case .caCentral1: "ca-central-1"
        case .euCentral1: "eu-central-1"
        case .euNorth1: "eu-north-1"
        case .euWest1: "eu-west-1"
        case .euWest2: "eu-west-2"
        case .euWest3: "eu-west-3"
        case .saEast1: "sa-east-1"
        case .usEast1: "us-east-1"
        case .usEast2: "us-east-2"
        case .usWest1: "us-west-1"
        case .usWest2: "us-west-2"
        case .other(let value): value
        }
    }
}

extension Okta.LogStreamSettingsAws {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apNortheast1
        case apNortheast2
        case apNortheast3
        case apSouth1
        case apSoutheast1
        case apSoutheast2
        case caCentral1
        case euCentral1
        case euNorth1
        case euWest1
        case euWest2
        case euWest3
        case saEast1
        case usEast1
        case usEast2
        case usWest1
        case usWest2
        case other(String)
    }
}
