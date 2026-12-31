import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationLicensing: Hashable, Sendable, JSON.Coded {
        @Named("seatCount")
        public var seatCount: Int64?

        public init(seatCount: Int64? = nil) {
            self.seatCount = seatCount
        }
    }
}
