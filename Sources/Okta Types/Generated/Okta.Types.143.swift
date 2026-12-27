public import JSON
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    public enum InlineHookChannel: Hashable, Sendable, JSON.Coded {
        indirect case inlineHookChannelHttp(Okta.InlineHookChannelHttp)
        indirect case inlineHookChannelOAuth(Okta.InlineHookChannelOAuth)
        case other(JSON)
    }
}

extension Okta.InlineHookChannel {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("HTTP") { return .inlineHookChannelHttp(try Okta.InlineHookChannelHttp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OAUTH") { return .inlineHookChannelOAuth(try Okta.InlineHookChannelOAuth.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inlineHookChannelHttp(let value): try Okta.InlineHookChannelHttp.coder.json(value)
                case .inlineHookChannelOAuth(let value): try Okta.InlineHookChannelOAuth.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
