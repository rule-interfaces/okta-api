import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MtlsTrustCredentials: Hashable, Sendable, JSON.Coded {
        public var audience: String?
        public var issuer: String?
        public var kid: String?
        public var revocation: Okta.MtlsTrustCredentials.Revocation?
        @Named("revocationCacheLifetime")
        public var revocationCacheLifetime: Double?

        public init(audience: String? = nil, issuer: String? = nil, kid: String? = nil, revocation: Okta.MtlsTrustCredentials.Revocation? = nil, revocationCacheLifetime: Double? = nil) {
            self.audience = audience
            self.issuer = issuer
            self.kid = kid
            self.revocation = revocation
            self.revocationCacheLifetime = revocationCacheLifetime
        }
    }
}

extension Okta.MtlsTrustCredentials.Revocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRL": .crl
            case "DELTA_CRL": .deltaCrl
            case "OCSP": .ocsp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crl: "CRL"
        case .deltaCrl: "DELTA_CRL"
        case .ocsp: "OCSP"
        case .other(let value): value
        }
    }
}

extension Okta.MtlsTrustCredentials {
    public enum Revocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crl
        case deltaCrl
        case ocsp
        case other(String)
    }
}
