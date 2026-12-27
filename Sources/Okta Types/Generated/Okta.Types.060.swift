public import JSON
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    public enum InlineHookChannelCreate: Hashable, Sendable, JSON.Coded {
        indirect case inlineHookChannelHttpCreate(Okta.InlineHookChannelHttpCreate)
        indirect case inlineHookChannelOAuthCreate(Okta.InlineHookChannelOAuthCreate)
        case other(JSON)
    }
}

extension Okta.InlineHookChannelCreate {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("HTTP") { return .inlineHookChannelHttpCreate(try Okta.InlineHookChannelHttpCreate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OAUTH") { return .inlineHookChannelOAuthCreate(try Okta.InlineHookChannelOAuthCreate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inlineHookChannelHttpCreate(let value): try Okta.InlineHookChannelHttpCreate.coder.json(value)
                case .inlineHookChannelOAuthCreate(let value): try Okta.InlineHookChannelOAuthCreate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
