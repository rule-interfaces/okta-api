import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    public enum UserFactorActivateRequest: Hashable, Sendable, JSON.Coded {
        indirect case call(Okta.UserFactorActivateRequest.Call)
        indirect case email(Okta.UserFactorActivateRequest.Email)
        indirect case push(Okta.UserFactorActivateRequest.Push)
        indirect case sms(Okta.UserFactorActivateRequest.Sms)
        indirect case tokenSoftwareTotp(Okta.UserFactorActivateRequest.TokenSoftwareTotp)
        indirect case u2f(Okta.UserFactorActivateRequest.U2f)
        indirect case webauthn(Okta.UserFactorActivateRequest.Webauthn)
        case other(JSON)
    }
}

extension Okta.UserFactorActivateRequest {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .call(try Okta.UserFactorActivateRequest.Call.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .email(try Okta.UserFactorActivateRequest.Email.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .push(try Okta.UserFactorActivateRequest.Push.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .sms(try Okta.UserFactorActivateRequest.Sms.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tokenSoftwareTotp(try Okta.UserFactorActivateRequest.TokenSoftwareTotp.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .u2f(try Okta.UserFactorActivateRequest.U2f.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .webauthn(try Okta.UserFactorActivateRequest.Webauthn.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .call(let value): try Okta.UserFactorActivateRequest.Call.coder.json(value)
                case .email(let value): try Okta.UserFactorActivateRequest.Email.coder.json(value)
                case .push(let value): try Okta.UserFactorActivateRequest.Push.coder.json(value)
                case .sms(let value): try Okta.UserFactorActivateRequest.Sms.coder.json(value)
                case .tokenSoftwareTotp(let value): try Okta.UserFactorActivateRequest.TokenSoftwareTotp.coder.json(value)
                case .u2f(let value): try Okta.UserFactorActivateRequest.U2f.coder.json(value)
                case .webauthn(let value): try Okta.UserFactorActivateRequest.Webauthn.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.UserFactorActivateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Call: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorActivateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorActivateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Push: Hashable, Sendable, JSON.Coded {
        @Named("useNumberMatchingChallenge")
        public var useNumberMatchingChallenge: Bool?

        public init(useNumberMatchingChallenge: Bool? = nil) {
            self.useNumberMatchingChallenge = useNumberMatchingChallenge
        }
    }
}

extension Okta.UserFactorActivateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sms: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorActivateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenSoftwareTotp: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorActivateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct U2f: Hashable, Sendable, JSON.Coded {
        @Named("clientData")
        public var clientData: String?
        @Named("registrationData")
        public var registrationData: String?

        public init(clientData: String? = nil, registrationData: String? = nil) {
            self.clientData = clientData
            self.registrationData = registrationData
        }
    }
}

extension Okta.UserFactorActivateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webauthn: Hashable, Sendable, JSON.Coded {
        public var attestation: String?
        @Named("clientData")
        public var clientData: String?

        public init(attestation: String? = nil, clientData: String? = nil) {
            self.attestation = attestation
            self.clientData = clientData
        }
    }
}
