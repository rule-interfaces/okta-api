import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAAGUIDResponseObject: Hashable, Sendable, JSON.Coded {
        public var aaguid: String?
        @Named("attestationRootCertificates")
        public var attestationRootCertificates: [Okta.CustomAAGUIDResponseObject.AttestationRootCertificates]?
        @Named("authenticatorCharacteristics")
        public var authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics?
        public var name: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            aaguid: String? = nil,
            attestationRootCertificates: [Okta.CustomAAGUIDResponseObject.AttestationRootCertificates]? = nil,
            authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics? = nil,
            name: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.aaguid = aaguid
            self.attestationRootCertificates = attestationRootCertificates
            self.authenticatorCharacteristics = authenticatorCharacteristics
            self.name = name
            self.links = links
        }
    }
}

extension Okta.CustomAAGUIDResponseObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttestationRootCertificates: Hashable, Sendable, JSON.Coded {
        public var x5c: String?
        @Named("x5t#S256")
        public var x5tS256: String?
        public var iss: String?
        public var exp: String?

        public init(x5c: String? = nil, x5tS256: String? = nil, iss: String? = nil, exp: String? = nil) {
            self.x5c = x5c
            self.x5tS256 = x5tS256
            self.iss = iss
            self.exp = exp
        }
    }
}
