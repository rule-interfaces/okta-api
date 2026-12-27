public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevicePostureIdP: Hashable, Sendable, JSON.Coded {
        public var compliant: Bool?
        public var managed: Bool?

        public init(compliant: Bool? = nil, managed: Bool? = nil) {
            self.compliant = compliant
            self.managed = managed
        }
    }
}
