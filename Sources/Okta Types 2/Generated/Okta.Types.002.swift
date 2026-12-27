import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WellKnownOrgMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var pipeline: Okta.WellKnownOrgMetadata.Pipeline?
        @Named("_links")
        public var links: Okta.WellKnownOrgMetadata.Links?

        public init(id: String? = nil, pipeline: Okta.WellKnownOrgMetadata.Pipeline? = nil, links: Okta.WellKnownOrgMetadata.Links? = nil) {
            self.id = id
            self.pipeline = pipeline
            self.links = links
        }
    }
}

extension Okta.WellKnownOrgMetadata.Pipeline {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "idx": .idx
            case "v1": .v1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .idx: "idx"
        case .v1: "v1"
        case .other(let value): value
        }
    }
}

extension Okta.WellKnownOrgMetadata {
    public enum Pipeline: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case idx
        case v1
        case other(String)
    }
}

extension Okta.WellKnownOrgMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var alternate: Okta.HrefObject?
        public var organization: Okta.HrefObject?

        public init(alternate: Okta.HrefObject? = nil, organization: Okta.HrefObject? = nil) {
            self.alternate = alternate
            self.organization = organization
        }
    }
}
