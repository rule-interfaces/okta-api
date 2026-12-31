public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerCredentialsSigningConfig: Hashable, Sendable, JSON.Coded {
        public var kid: String?
        @Named("lastRotated")
        public var lastRotated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("nextRotation")
        public var nextRotation: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("rotationMode")
        public var rotationMode: Okta.AuthorizationServerCredentialsSigningConfig.RotationMode?
        public var use: String?

        public init(
            kid: String? = nil,
            lastRotated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextRotation: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rotationMode: Okta.AuthorizationServerCredentialsSigningConfig.RotationMode? = nil,
            use: String? = nil
        ) {
            self.kid = kid
            self.lastRotated = lastRotated
            self.nextRotation = nextRotation
            self.rotationMode = rotationMode
            self.use = use
        }
    }
}

extension Okta.AuthorizationServerCredentialsSigningConfig.RotationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension Okta.AuthorizationServerCredentialsSigningConfig {
    public enum RotationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}
