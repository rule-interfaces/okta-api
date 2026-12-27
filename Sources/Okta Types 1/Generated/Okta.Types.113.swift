public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WellKnownSSFMetadataSpecUrn: Hashable, Sendable, JSON.Coded {
        public var specUrn: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(specUrn: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.specUrn = specUrn
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppConnectionUserProvisionJWKList: Hashable, Sendable, JSON.Coded {
        public var keys: [Okta.JsonWebKey]

        public init(keys: [Okta.JsonWebKey]) {
            self.keys = keys
        }
    }
}
