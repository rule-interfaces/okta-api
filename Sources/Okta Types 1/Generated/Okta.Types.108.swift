public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ECKeyJWK: Hashable, Sendable, JSON.Coded {
        public let crv: Okta.ECKeyJWK.Crv
        public var kid: String
        public let kty: Okta.ECKeyJWK.Kty
        public var use: Okta.ECKeyJWK.Use
        public var x: String
        public var y: String

        public init(kid: String, use: Okta.ECKeyJWK.Use, x: String, y: String) {
            self.kid = kid
            self.use = use
            self.x = x
            self.y = y
            self.crv = .p384
            self.kty = .ec
        }

        private init(crv: Okta.ECKeyJWK.Crv, kid: String, kty: Okta.ECKeyJWK.Kty, use: Okta.ECKeyJWK.Use, x: String, y: String) {
            self.crv = crv
            self.kid = kid
            self.kty = kty
            self.use = use
            self.x = x
            self.y = y
        }
    }
}

extension Okta.ECKeyJWK.Crv {
    public var description: String { rawValue }
}

extension Okta.ECKeyJWK.Kty {
    public var description: String { rawValue }
}

extension Okta.ECKeyJWK.Use {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enc": .enc
            case "sig": .sig
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enc: "enc"
        case .sig: "sig"
        case .other(let value): value
        }
    }
}

extension Okta.ECKeyJWK {
    public enum Crv: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case p384 = "P-384"
    }
}

extension Okta.ECKeyJWK {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ec = "EC"
    }
}

extension Okta.ECKeyJWK {
    public enum Use: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enc
        case sig
        case other(String)
    }
}
