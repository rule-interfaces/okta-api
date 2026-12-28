public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationCredentialsSigning: Hashable, Sendable, JSON.Coded {
        public var kid: String?
        @Named("lastRotated")
        public var lastRotated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("nextRotation")
        public var nextRotation: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("rotationMode")
        public var rotationMode: String?
        public var use: String?

        public init(
            kid: String? = nil,
            lastRotated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextRotation: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rotationMode: String? = nil,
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
