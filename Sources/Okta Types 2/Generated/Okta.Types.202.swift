import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlApplicationSettingsSignOn: Hashable, Sendable, JSON.Coded {
        @Named("allowMultipleAcsEndpoints")
        public var allowMultipleAcsEndpoints: Bool
        @Named("assertionSigned")
        public var assertionSigned: Bool
        @Named("honorForceAuthn")
        public var honorForceAuthn: Bool
        @Named("requestCompressed")
        public var requestCompressed: Bool
        @Named("responseSigned")
        public var responseSigned: Bool
        @Named("acsEndpoints")
        public var acsEndpoints: [Okta.AcsEndpoint]?
        @Named("assertionEncryption")
        public var assertionEncryption: Okta.SamlAssertionEncryption?
        @Named("attributeStatements")
        public var attributeStatements: [Okta.SamlAttributeStatement]?
        public var audience: String?
        @Named("audienceOverride")
        public var audienceOverride: String?
        @Named("authnContextClassRef")
        public var authnContextClassRef: Okta.SamlApplicationSettingsSignOn.AuthnContextClassRef?
        @Named("configuredAttributeStatements")
        public var configuredAttributeStatements: [Okta.SamlAttributeStatement]?
        @Named("defaultRelayState")
        public var defaultRelayState: String?
        public var destination: String?
        @Named("destinationOverride")
        public var destinationOverride: String?
        @Named("digestAlgorithm")
        public var digestAlgorithm: Okta.SamlApplicationSettingsSignOn.DigestAlgorithm?
        @Named("idpIssuer")
        public var idpIssuer: String?
        @Named("inlineHooks")
        public var inlineHooks: [Okta.SignOnInlineHook]?
        @Named("participateSlo")
        public var participateSlo: Okta.SloParticipate?
        public var recipient: String?
        @Named("recipientOverride")
        public var recipientOverride: String?
        @Named("samlAssertionLifetimeSeconds")
        public var samlAssertionLifetimeSeconds: Int64?
        @Named("signatureAlgorithm")
        public var signatureAlgorithm: Okta.SamlApplicationSettingsSignOn.SignatureAlgorithm?
        public var slo: Okta.SingleLogout?
        @Named("spCertificate")
        public var spCertificate: Okta.SamlSpCertificate?
        @Named("spIssuer")
        public var spIssuer: String?
        @Named("ssoAcsUrl")
        public var ssoAcsUrl: String?
        @Named("ssoAcsUrlOverride")
        public var ssoAcsUrlOverride: String?
        @Named("subjectNameIdFormat")
        public var subjectNameIdFormat: Okta.SamlApplicationSettingsSignOn.SubjectNameIdFormat?
        @Named("subjectNameIdTemplate")
        public var subjectNameIdTemplate: String?

        public init(
            allowMultipleAcsEndpoints: Bool,
            assertionSigned: Bool,
            honorForceAuthn: Bool,
            requestCompressed: Bool,
            responseSigned: Bool,
            acsEndpoints: [Okta.AcsEndpoint]? = nil,
            assertionEncryption: Okta.SamlAssertionEncryption? = nil,
            attributeStatements: [Okta.SamlAttributeStatement]? = nil,
            audience: String? = nil,
            audienceOverride: String? = nil,
            authnContextClassRef: Okta.SamlApplicationSettingsSignOn.AuthnContextClassRef? = nil,
            configuredAttributeStatements: [Okta.SamlAttributeStatement]? = nil,
            defaultRelayState: String? = nil,
            destination: String? = nil,
            destinationOverride: String? = nil,
            digestAlgorithm: Okta.SamlApplicationSettingsSignOn.DigestAlgorithm? = nil,
            idpIssuer: String? = nil,
            inlineHooks: [Okta.SignOnInlineHook]? = nil,
            participateSlo: Okta.SloParticipate? = nil,
            recipient: String? = nil,
            recipientOverride: String? = nil,
            samlAssertionLifetimeSeconds: Int64? = nil,
            signatureAlgorithm: Okta.SamlApplicationSettingsSignOn.SignatureAlgorithm? = nil,
            slo: Okta.SingleLogout? = nil,
            spCertificate: Okta.SamlSpCertificate? = nil,
            spIssuer: String? = nil,
            ssoAcsUrl: String? = nil,
            ssoAcsUrlOverride: String? = nil,
            subjectNameIdFormat: Okta.SamlApplicationSettingsSignOn.SubjectNameIdFormat? = nil,
            subjectNameIdTemplate: String? = nil
        ) {
            self.allowMultipleAcsEndpoints = allowMultipleAcsEndpoints
            self.assertionSigned = assertionSigned
            self.honorForceAuthn = honorForceAuthn
            self.requestCompressed = requestCompressed
            self.responseSigned = responseSigned
            self.acsEndpoints = acsEndpoints
            self.assertionEncryption = assertionEncryption
            self.attributeStatements = attributeStatements
            self.audience = audience
            self.audienceOverride = audienceOverride
            self.authnContextClassRef = authnContextClassRef
            self.configuredAttributeStatements = configuredAttributeStatements
            self.defaultRelayState = defaultRelayState
            self.destination = destination
            self.destinationOverride = destinationOverride
            self.digestAlgorithm = digestAlgorithm
            self.idpIssuer = idpIssuer
            self.inlineHooks = inlineHooks
            self.participateSlo = participateSlo
            self.recipient = recipient
            self.recipientOverride = recipientOverride
            self.samlAssertionLifetimeSeconds = samlAssertionLifetimeSeconds
            self.signatureAlgorithm = signatureAlgorithm
            self.slo = slo
            self.spCertificate = spCertificate
            self.spIssuer = spIssuer
            self.ssoAcsUrl = ssoAcsUrl
            self.ssoAcsUrlOverride = ssoAcsUrlOverride
            self.subjectNameIdFormat = subjectNameIdFormat
            self.subjectNameIdTemplate = subjectNameIdTemplate
        }
    }
}

extension Okta.SamlApplicationSettingsSignOn.AuthnContextClassRef {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "urn:federation:authentication:windows": .urnFederationAuthenticationWindows
            case "oasis:names:tc:SAML:2.0:ac:classes:Kerberos": .oasisNamesTcSaml20AcClassesKerberos
            case "urn:oasis:names:tc:SAML:2.0:ac:classes:Password": .urnOasisNamesTcSaml20AcClassesPassword
            case "urn:oasis:names:tc:SAML:2.0:ac:classes:PasswordProtectedTransport": .urnOasisNamesTcSaml20AcClassesPasswordProtectedTransport
            case "urn:oasis:names:tc:SAML:2.0:ac:classes:TLSClient": .urnOasisNamesTcSaml20AcClassesTlsClient
            case "urn:oasis:names:tc:SAML:2.0:ac:classes:unspecified": .urnOasisNamesTcSaml20AcClassesUnspecified
            case "urn:oasis:names:tc:SAML:2.0:ac:classes:X509": .urnOasisNamesTcSaml20AcClassesX509
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .urnFederationAuthenticationWindows: "urn:federation:authentication:windows"
        case .oasisNamesTcSaml20AcClassesKerberos: "oasis:names:tc:SAML:2.0:ac:classes:Kerberos"
        case .urnOasisNamesTcSaml20AcClassesPassword: "urn:oasis:names:tc:SAML:2.0:ac:classes:Password"
        case .urnOasisNamesTcSaml20AcClassesPasswordProtectedTransport: "urn:oasis:names:tc:SAML:2.0:ac:classes:PasswordProtectedTransport"
        case .urnOasisNamesTcSaml20AcClassesTlsClient: "urn:oasis:names:tc:SAML:2.0:ac:classes:TLSClient"
        case .urnOasisNamesTcSaml20AcClassesUnspecified: "urn:oasis:names:tc:SAML:2.0:ac:classes:unspecified"
        case .urnOasisNamesTcSaml20AcClassesX509: "urn:oasis:names:tc:SAML:2.0:ac:classes:X509"
        case .other(let value): value
        }
    }
}

extension Okta.SamlApplicationSettingsSignOn.DigestAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHA1": .sha1
            case "SHA256": .sha256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sha1: "SHA1"
        case .sha256: "SHA256"
        case .other(let value): value
        }
    }
}

extension Okta.SamlApplicationSettingsSignOn.SignatureAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA_SHA1": .rsaSha1
            case "RSA_SHA256": .rsaSha256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaSha1: "RSA_SHA1"
        case .rsaSha256: "RSA_SHA256"
        case .other(let value): value
        }
    }
}

extension Okta.SamlApplicationSettingsSignOn.SubjectNameIdFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "urn:oasis:names:tc:SAML:1.1:nameid-format:emailAddress": .urnOasisNamesTcSaml11NameidFormatEmailAddress
            case "urn:oasis:names:tc:SAML:2.0:nameid-format:persistent": .urnOasisNamesTcSaml20NameidFormatPersistent
            case "urn:oasis:names:tc:SAML:2.0:nameid-format:transient": .urnOasisNamesTcSaml20NameidFormatTransient
            case "urn:oasis:names:tc:SAML:1.1:nameid-format:unspecified": .urnOasisNamesTcSaml11NameidFormatUnspecified
            case "urn:oasis:names:tc:SAML:1.1:nameid-format:x509SubjectName": .urnOasisNamesTcSaml11NameidFormatX509SubjectName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .urnOasisNamesTcSaml11NameidFormatEmailAddress: "urn:oasis:names:tc:SAML:1.1:nameid-format:emailAddress"
        case .urnOasisNamesTcSaml20NameidFormatPersistent: "urn:oasis:names:tc:SAML:2.0:nameid-format:persistent"
        case .urnOasisNamesTcSaml20NameidFormatTransient: "urn:oasis:names:tc:SAML:2.0:nameid-format:transient"
        case .urnOasisNamesTcSaml11NameidFormatUnspecified: "urn:oasis:names:tc:SAML:1.1:nameid-format:unspecified"
        case .urnOasisNamesTcSaml11NameidFormatX509SubjectName: "urn:oasis:names:tc:SAML:1.1:nameid-format:x509SubjectName"
        case .other(let value): value
        }
    }
}

extension Okta.SamlApplicationSettingsSignOn {
    public enum AuthnContextClassRef: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case urnFederationAuthenticationWindows
        case oasisNamesTcSaml20AcClassesKerberos
        case urnOasisNamesTcSaml20AcClassesPassword
        case urnOasisNamesTcSaml20AcClassesPasswordProtectedTransport
        case urnOasisNamesTcSaml20AcClassesTlsClient
        case urnOasisNamesTcSaml20AcClassesUnspecified
        case urnOasisNamesTcSaml20AcClassesX509
        case other(String)
    }
}

extension Okta.SamlApplicationSettingsSignOn {
    public enum DigestAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha1
        case sha256
        case other(String)
    }
}

extension Okta.SamlApplicationSettingsSignOn {
    public enum SignatureAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaSha1
        case rsaSha256
        case other(String)
    }
}

extension Okta.SamlApplicationSettingsSignOn {
    public enum SubjectNameIdFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case urnOasisNamesTcSaml11NameidFormatEmailAddress
        case urnOasisNamesTcSaml20NameidFormatPersistent
        case urnOasisNamesTcSaml20NameidFormatTransient
        case urnOasisNamesTcSaml11NameidFormatUnspecified
        case urnOasisNamesTcSaml11NameidFormatX509SubjectName
        case other(String)
    }
}
