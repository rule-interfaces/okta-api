import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceSignalCollectionPolicyRuleActions: Hashable, Sendable, JSON.Coded {
        @Named("deviceSignalCollection")
        public var deviceSignalCollection: Okta.DeviceSignalCollectionPolicyRuleDeviceSignalCollection?

        public init(deviceSignalCollection: Okta.DeviceSignalCollectionPolicyRuleDeviceSignalCollection? = nil) {
            self.deviceSignalCollection = deviceSignalCollection
        }
    }
}
