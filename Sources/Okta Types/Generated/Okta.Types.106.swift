public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDevice: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var device: Okta.Device?
        @Named("deviceUserId")
        public var deviceUserId: String?

        @inline(never)
        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, device: Okta.Device? = nil, deviceUserId: String? = nil) {
            self.created = created
            self.device = device
            self.deviceUserId = deviceUserId
        }
    }
}
