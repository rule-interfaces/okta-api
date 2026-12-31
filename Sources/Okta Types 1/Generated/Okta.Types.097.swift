import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    public enum UserFactorVerifyRequest: Hashable, Sendable, JSON.Coded {
        indirect case call(Okta.UserFactorVerifyRequest.Call)
        indirect case sms(Okta.UserFactorVerifyRequest.Sms)
        indirect case push(Okta.UserFactorVerifyRequest.Push)
        indirect case email(Okta.UserFactorVerifyRequest.Email)
        indirect case question(Okta.UserFactorVerifyRequest.Question)
        indirect case tokenSoftwareTotp(Okta.UserFactorVerifyRequest.TokenSoftwareTotp)
        indirect case tokenHotp(Okta.UserFactorVerifyRequest.TokenHotp)
        indirect case tokenHardware(Okta.UserFactorVerifyRequest.TokenHardware)
        indirect case token(Okta.UserFactorVerifyRequest.Token)
        indirect case u2f(Okta.UserFactorVerifyRequest.U2f)
        indirect case webauthn(Okta.UserFactorVerifyRequest.Webauthn)
        case other(JSON)
    }
}

extension Okta.UserFactorVerifyRequest {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .call(try Okta.UserFactorVerifyRequest.Call.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .sms(try Okta.UserFactorVerifyRequest.Sms.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .push(try Okta.UserFactorVerifyRequest.Push.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .email(try Okta.UserFactorVerifyRequest.Email.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .question(try Okta.UserFactorVerifyRequest.Question.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tokenSoftwareTotp(try Okta.UserFactorVerifyRequest.TokenSoftwareTotp.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tokenHotp(try Okta.UserFactorVerifyRequest.TokenHotp.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tokenHardware(try Okta.UserFactorVerifyRequest.TokenHardware.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .token(try Okta.UserFactorVerifyRequest.Token.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .u2f(try Okta.UserFactorVerifyRequest.U2f.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .webauthn(try Okta.UserFactorVerifyRequest.Webauthn.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .call(let value): try Okta.UserFactorVerifyRequest.Call.coder.json(value)
                case .sms(let value): try Okta.UserFactorVerifyRequest.Sms.coder.json(value)
                case .push(let value): try Okta.UserFactorVerifyRequest.Push.coder.json(value)
                case .email(let value): try Okta.UserFactorVerifyRequest.Email.coder.json(value)
                case .question(let value): try Okta.UserFactorVerifyRequest.Question.coder.json(value)
                case .tokenSoftwareTotp(let value): try Okta.UserFactorVerifyRequest.TokenSoftwareTotp.coder.json(value)
                case .tokenHotp(let value): try Okta.UserFactorVerifyRequest.TokenHotp.coder.json(value)
                case .tokenHardware(let value): try Okta.UserFactorVerifyRequest.TokenHardware.coder.json(value)
                case .token(let value): try Okta.UserFactorVerifyRequest.Token.coder.json(value)
                case .u2f(let value): try Okta.UserFactorVerifyRequest.U2f.coder.json(value)
                case .webauthn(let value): try Okta.UserFactorVerifyRequest.Webauthn.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Call: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sms: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Push: Hashable, Sendable, JSON.Coded {
        @Named("useNumberMatchingChallenge")
        public var useNumberMatchingChallenge: Bool?

        public init(useNumberMatchingChallenge: Bool? = nil) {
            self.useNumberMatchingChallenge = useNumberMatchingChallenge
        }
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Question: Hashable, Sendable, JSON.Coded {
        public var answer: String?

        public init(answer: String? = nil) {
            self.answer = answer
        }
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenSoftwareTotp: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenHotp: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenHardware: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct U2f: Hashable, Sendable, JSON.Coded {
        @Named("clientData")
        public var clientData: String?
        @Named("signatureData")
        public var signatureData: JSON?

        public init(clientData: String? = nil, signatureData: JSON? = nil) {
            self.clientData = clientData
            self.signatureData = signatureData
        }
    }
}

extension Okta.UserFactorVerifyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webauthn: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorData")
        public var authenticatorData: String?
        @Named("clientData")
        public var clientData: String?
        @Named("signatureData")
        public var signatureData: String?

        public init(authenticatorData: String? = nil, clientData: String? = nil, signatureData: String? = nil) {
            self.authenticatorData = authenticatorData
            self.clientData = clientData
            self.signatureData = signatureData
        }
    }
}
