public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServer: Hashable, Sendable, JSON.Coded {
        @Named("accessTokenEncryptedResponseAlgorithm")
        public var accessTokenEncryptedResponseAlgorithm: Okta.AuthorizationServer.AccessTokenEncryptedResponseAlgorithm?
        public var audiences: [String]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var credentials: Okta.AuthorizationServerCredentials?
        public var description: String?
        public var id: String?
        public var issuer: String?
        @Named("issuerMode")
        public var issuerMode: String?
        public var jwks: Okta.ResourceServerJsonWebKeys?
        public var jwksUri: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: Okta.AuthorizationServer.Status?
        @Named("_links")
        public var links: Okta.AuthServerLinks?

        @inline(never)
        public init(
            accessTokenEncryptedResponseAlgorithm: Okta.AuthorizationServer.AccessTokenEncryptedResponseAlgorithm? = nil,
            audiences: [String]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            credentials: Okta.AuthorizationServerCredentials? = nil,
            description: String? = nil,
            id: String? = nil,
            issuer: String? = nil,
            issuerMode: String? = nil,
            jwks: Okta.ResourceServerJsonWebKeys? = nil,
            jwksUri: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: Okta.AuthorizationServer.Status? = nil,
            links: Okta.AuthServerLinks? = nil
        ) {
            self.accessTokenEncryptedResponseAlgorithm = accessTokenEncryptedResponseAlgorithm
            self.audiences = audiences
            self.created = created
            self.credentials = credentials
            self.description = description
            self.id = id
            self.issuer = issuer
            self.issuerMode = issuerMode
            self.jwks = jwks
            self.jwksUri = jwksUri
            self.lastUpdated = lastUpdated
            self.name = name
            self.status = status
            self.links = links
        }
    }
}

extension Okta.AuthorizationServer.AccessTokenEncryptedResponseAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP-256": .rsaOaep256
            case "RSA-OAEP-384": .rsaOaep384
            case "RSA-OAEP-512": .rsaOaep512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep256: "RSA-OAEP-256"
        case .rsaOaep384: "RSA-OAEP-384"
        case .rsaOaep512: "RSA-OAEP-512"
        case .other(let value): value
        }
    }
}

extension Okta.AuthorizationServer.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.AuthorizationServer {
    public enum AccessTokenEncryptedResponseAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep256
        case rsaOaep384
        case rsaOaep512
        case other(String)
    }
}

extension Okta.AuthorizationServer {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
