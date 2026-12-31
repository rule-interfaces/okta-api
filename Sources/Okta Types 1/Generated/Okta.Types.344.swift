import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceSignalCollectionPolicyRuleDeviceSignalCollection: Hashable, Sendable, JSON.Coded {
        @Named("deviceContextProviders")
        public var deviceContextProviders: [Okta.DeviceContextProvider]?

        public init(deviceContextProviders: [Okta.DeviceContextProvider]? = nil) {
            self.deviceContextProviders = deviceContextProviders
        }
    }
}
