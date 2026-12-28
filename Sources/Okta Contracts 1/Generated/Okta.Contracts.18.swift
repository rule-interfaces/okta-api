public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts1.Api.V1.Apps.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jwks: Jwks.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle { get }
            func list(appId: String) async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply.List]
            func create(appId: String, _ request: OktaContracts1.Api.V1.Apps.Credentials.Jwks.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply.Create
            func get(appId: String, keyId: String) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply.Get
            func delete(appId: String, keyId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "credentials/jwks"
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/jwks"
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.Credentials.Jwks.Request.CreateBody.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "credentials/jwks"
        \.keyId
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "credentials/jwks"
        \.keyId
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case oAuth2ClientJsonSigningKeyRequest(Okta.OAuth2ClientJsonSigningKeyRequest)
        indirect case oAuth2ClientJsonEncryptionKeyRequest(Okta.OAuth2ClientJsonEncryptionKeyRequest)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks {
    public enum Reply {}
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case any(Okta.OAuth2ClientJsonSigningKeyResponse)
        indirect case oAuth2ClientJsonEncryptionKeyResponse(Okta.OAuth2ClientJsonEncryptionKeyResponse)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case any(Okta.OAuth2ClientJsonSigningKeyResponse)
        indirect case oAuth2ClientJsonEncryptionKeyResponse(Okta.OAuth2ClientJsonEncryptionKeyResponse)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case any(Okta.OAuth2ClientJsonSigningKeyResponse)
        indirect case oAuth2ClientJsonEncryptionKeyResponse(Okta.OAuth2ClientJsonEncryptionKeyResponse)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Okta.OAuth2ClientJsonSigningKeyResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .oAuth2ClientJsonEncryptionKeyResponse(try Okta.OAuth2ClientJsonEncryptionKeyResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Okta.OAuth2ClientJsonSigningKeyResponse.coder.json(value)
                case .oAuth2ClientJsonEncryptionKeyResponse(let value): try Okta.OAuth2ClientJsonEncryptionKeyResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Request.CreateBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .oAuth2ClientJsonSigningKeyRequest(try Okta.OAuth2ClientJsonSigningKeyRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .oAuth2ClientJsonEncryptionKeyRequest(try Okta.OAuth2ClientJsonEncryptionKeyRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .oAuth2ClientJsonSigningKeyRequest(let value): try Okta.OAuth2ClientJsonSigningKeyRequest.coder.json(value)
                case .oAuth2ClientJsonEncryptionKeyRequest(let value): try Okta.OAuth2ClientJsonEncryptionKeyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply.Create {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Okta.OAuth2ClientJsonSigningKeyResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .oAuth2ClientJsonEncryptionKeyResponse(try Okta.OAuth2ClientJsonEncryptionKeyResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Okta.OAuth2ClientJsonSigningKeyResponse.coder.json(value)
                case .oAuth2ClientJsonEncryptionKeyResponse(let value): try Okta.OAuth2ClientJsonEncryptionKeyResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Okta.OAuth2ClientJsonSigningKeyResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .oAuth2ClientJsonEncryptionKeyResponse(try Okta.OAuth2ClientJsonEncryptionKeyResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Okta.OAuth2ClientJsonSigningKeyResponse.coder.json(value)
                case .oAuth2ClientJsonEncryptionKeyResponse(let value): try Okta.OAuth2ClientJsonEncryptionKeyResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
