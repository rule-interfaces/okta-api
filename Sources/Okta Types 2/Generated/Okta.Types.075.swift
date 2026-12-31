public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventHookChannel: Hashable, Sendable, JSON.Coded {
        public var config: Okta.EventHookChannelConfig
        public let type: Okta.EventHookChannel.TypeValue
        public var version: String

        public init(config: Okta.EventHookChannelConfig, version: String) {
            self.config = config
            self.version = version
            self.type = .http
        }

        private init(config: Okta.EventHookChannelConfig, type: Okta.EventHookChannel.TypeValue, version: String) {
            self.config = config
            self.type = type
            self.version = version
        }
    }
}

extension Okta.EventHookChannel.TypeValue {
    public var description: String { rawValue }
}

extension Okta.EventHookChannel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http = "HTTP"
    }
}
