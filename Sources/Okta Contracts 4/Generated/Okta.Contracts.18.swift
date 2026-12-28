public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts4.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InlineHooks: InlineHooks.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts4.Api.V1.InlineHooks.Lifecycle { get }
            func list(_ query: OktaContracts4.Api.V1.InlineHooks.Request.ListQuery) async throws(Okta.Failure) -> [Okta.InlineHook]
            func create(_ request: OktaContracts4.Api.V1.InlineHooks.Request.Create) async throws(Okta.Failure) -> Okta.InlineHookCreateResponse
            func get(inlineHookId: String) async throws(Okta.Failure) -> Okta.InlineHook
            func update(inlineHookId: String, _ request: OktaContracts4.Api.V1.InlineHooks.Request.Update) async throws(Okta.Failure) -> Okta.InlineHook
            func replace(inlineHookId: String, _ request: OktaContracts4.Api.V1.InlineHooks.Request.Replace) async throws(Okta.Failure) -> Okta.InlineHook
            func delete(inlineHookId: String) async throws(Okta.Failure)
            func execute(inlineHookId: String, _ request: OktaContracts4.Api.V1.InlineHooks.Request.ExecuteBody) async throws(Okta.Failure) -> OktaContracts4.Api.V1.InlineHooks.Reply.Execute
        }
    }
}

extension OktaContracts4.Api.V1.InlineHooks: HTTP.Interface {}

extension OktaContracts4.Api.V1.InlineHooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/inlineHooks"
        HTTP.Query.form(OktaContracts4.Api.V1.InlineHooks.Request.ListQuery.self)
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/inlineHooks"
        HTTP.Body.json(OktaContracts4.Api.V1.InlineHooks.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/inlineHooks"
        \.inlineHookId
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/inlineHooks"
        \.inlineHookId
        HTTP.Body.json(OktaContracts4.Api.V1.InlineHooks.Request.Update.self)
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/inlineHooks"
        \.inlineHookId
        HTTP.Body.json(OktaContracts4.Api.V1.InlineHooks.Request.Replace.self)
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/inlineHooks"
        \.inlineHookId
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Execute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/inlineHooks"
        \.inlineHookId
        "execute"
        HTTP.Body.json(OktaContracts4.Api.V1.InlineHooks.Request.ExecuteBody.self)
    }
}

extension OktaContracts4.Api.V1.InlineHooks {
    public enum Request {}
}

extension OktaContracts4.Api.V1.InlineHooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: OktaContracts4.Api.V1.InlineHooks.Request.ListQuery.TypeValue?

        public init(type: OktaContracts4.Api.V1.InlineHooks.Request.ListQuery.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var channel: Okta.InlineHookChannelCreate?
        public var name: String?
        public var type: OktaContracts4.Api.V1.InlineHooks.Request.Create.TypeValue?
        public var version: String?

        public init(channel: Okta.InlineHookChannelCreate? = nil, name: String? = nil, type: OktaContracts4.Api.V1.InlineHooks.Request.Create.TypeValue? = nil, version: String? = nil) {
            self.channel = channel
            self.name = name
            self.type = type
            self.version = version
        }
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var channel: Okta.InlineHookChannelCreate?
        public var name: String?
        public var version: String?

        public init(channel: Okta.InlineHookChannelCreate? = nil, name: String? = nil, version: String? = nil) {
            self.channel = channel
            self.name = name
            self.version = version
        }
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var channel: Okta.InlineHookChannelCreate?
        public var name: String?
        public var version: String?

        public init(channel: Okta.InlineHookChannelCreate? = nil, name: String? = nil, version: String? = nil) {
            self.channel = channel
            self.name = name
            self.version = version
        }
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Request {
    public enum ExecuteBody: Hashable, Sendable, JSON.Coded {
        indirect case passwordImportRequestExecute(Okta.PasswordImportRequestExecute)
        indirect case telephonyRequestExecute(Okta.TelephonyRequestExecute)
        indirect case any(Okta.RegistrationInlineHookRequest)
        indirect case tokenRequest(Okta.TokenRequest)
        indirect case samlPayloadExecute(Okta.SAMLPayloadExecute)
        indirect case userImportRequestExecute(Okta.UserImportRequestExecute)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.InlineHooks {
    public enum Reply {}
}

extension OktaContracts4.Api.V1.InlineHooks.Reply {
    public enum Execute: Hashable, Sendable, JSON.Coded {
        indirect case passwordImportResponse(Okta.PasswordImportResponse)
        indirect case telephonyResponse(Okta.TelephonyResponse)
        indirect case registrationInlineHookResponse(Okta.RegistrationInlineHookResponse)
        indirect case tokenHookResponse(Okta.TokenHookResponse)
        indirect case samlHookResponse(Okta.SAMLHookResponse)
        indirect case userImportResponse(Okta.UserImportResponse)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension OktaContracts4.Api.V1.InlineHooks.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case comOktaImportTransform = "com.okta.import.transform"
        case comOktaOauth2TokensTransform = "com.okta.oauth2.tokens.transform"
        case comOktaSamlTokensTransform = "com.okta.saml.tokens.transform"
        case comOktaUserCredentialPasswordImport = "com.okta.user.credential.password.import"
        case comOktaUserPreRegistration = "com.okta.user.pre-registration"
        case comOktaTelephonyProvider = "com.okta.telephony.provider"
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "com.okta.import.transform": .comOktaImportTransform
            case "com.okta.oauth2.tokens.transform": .comOktaOauth2TokensTransform
            case "com.okta.saml.tokens.transform": .comOktaSamlTokensTransform
            case "com.okta.telephony.provider": .comOktaTelephonyProvider
            case "com.okta.user.credential.password.import": .comOktaUserCredentialPasswordImport
            case "com.okta.user.pre-registration": .comOktaUserPreRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comOktaImportTransform: "com.okta.import.transform"
        case .comOktaOauth2TokensTransform: "com.okta.oauth2.tokens.transform"
        case .comOktaSamlTokensTransform: "com.okta.saml.tokens.transform"
        case .comOktaTelephonyProvider: "com.okta.telephony.provider"
        case .comOktaUserCredentialPasswordImport: "com.okta.user.credential.password.import"
        case .comOktaUserPreRegistration: "com.okta.user.pre-registration"
        case .other(let value): value
        }
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comOktaImportTransform
        case comOktaOauth2TokensTransform
        case comOktaSamlTokensTransform
        case comOktaTelephonyProvider
        case comOktaUserCredentialPasswordImport
        case comOktaUserPreRegistration
        case other(String)
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Request.ExecuteBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .passwordImportRequestExecute(try Okta.PasswordImportRequestExecute.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .telephonyRequestExecute(try Okta.TelephonyRequestExecute.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Okta.RegistrationInlineHookRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tokenRequest(try Okta.TokenRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .samlPayloadExecute(try Okta.SAMLPayloadExecute.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .userImportRequestExecute(try Okta.UserImportRequestExecute.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .passwordImportRequestExecute(let value): try Okta.PasswordImportRequestExecute.coder.json(value)
                case .telephonyRequestExecute(let value): try Okta.TelephonyRequestExecute.coder.json(value)
                case .any(let value): try Okta.RegistrationInlineHookRequest.coder.json(value)
                case .tokenRequest(let value): try Okta.TokenRequest.coder.json(value)
                case .samlPayloadExecute(let value): try Okta.SAMLPayloadExecute.coder.json(value)
                case .userImportRequestExecute(let value): try Okta.UserImportRequestExecute.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.InlineHooks.Reply.Execute {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .passwordImportResponse(try Okta.PasswordImportResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .telephonyResponse(try Okta.TelephonyResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .registrationInlineHookResponse(try Okta.RegistrationInlineHookResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tokenHookResponse(try Okta.TokenHookResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .samlHookResponse(try Okta.SAMLHookResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .userImportResponse(try Okta.UserImportResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .passwordImportResponse(let value): try Okta.PasswordImportResponse.coder.json(value)
                case .telephonyResponse(let value): try Okta.TelephonyResponse.coder.json(value)
                case .registrationInlineHookResponse(let value): try Okta.RegistrationInlineHookResponse.coder.json(value)
                case .tokenHookResponse(let value): try Okta.TokenHookResponse.coder.json(value)
                case .samlHookResponse(let value): try Okta.SAMLHookResponse.coder.json(value)
                case .userImportResponse(let value): try Okta.UserImportResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
