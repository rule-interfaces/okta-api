public import JSON

extension Okta {
    public enum EnrollmentPolicyAuthenticatorGracePeriod: Hashable, Sendable, JSON.Coded {
        indirect case byDateTimeAuthenticatorGracePeriodExpiry(Okta.ByDateTimeAuthenticatorGracePeriodExpiry)
        indirect case bySkipCountAuthenticatorGracePeriod(Okta.BySkipCountAuthenticatorGracePeriod)
        case other(JSON)
    }
}

extension Okta.EnrollmentPolicyAuthenticatorGracePeriod {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("BY_DATE_TIME") {
                    return .byDateTimeAuthenticatorGracePeriodExpiry(try Okta.ByDateTimeAuthenticatorGracePeriodExpiry.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("BY_SKIP_COUNT") { return .bySkipCountAuthenticatorGracePeriod(try Okta.BySkipCountAuthenticatorGracePeriod.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .byDateTimeAuthenticatorGracePeriodExpiry(let value): try Okta.ByDateTimeAuthenticatorGracePeriodExpiry.coder.json(value)
                case .bySkipCountAuthenticatorGracePeriod(let value): try Okta.BySkipCountAuthenticatorGracePeriod.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
