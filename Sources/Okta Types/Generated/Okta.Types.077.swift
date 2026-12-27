import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimulatePolicyEvaluations: Hashable, Sendable, JSON.Coded {
        public var evaluated: Okta.SimulatePolicyEvaluations.Evaluated?
        @Named("policyType")
        public var policyType: [Okta.SimulatePolicyEvaluations.PolicyType]?
        public var result: Okta.SimulatePolicyResult?
        public var status: Okta.SimulatePolicyEvaluations.Status?
        public var undefined: Okta.SimulatePolicyEvaluations.Undefined?

        public init(
            evaluated: Okta.SimulatePolicyEvaluations.Evaluated? = nil,
            policyType: [Okta.SimulatePolicyEvaluations.PolicyType]? = nil,
            result: Okta.SimulatePolicyResult? = nil,
            status: Okta.SimulatePolicyEvaluations.Status? = nil,
            undefined: Okta.SimulatePolicyEvaluations.Undefined? = nil
        ) {
            self.evaluated = evaluated
            self.policyType = policyType
            self.result = result
            self.status = status
            self.undefined = undefined
        }
    }
}

extension Okta.SimulatePolicyEvaluations.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESS_POLICY": .accessPolicy
            case "MFA_ENROLL": .mfaEnroll
            case "OKTA_SIGN_ON": .oktaSignOn
            case "PROFILE_ENROLLMENT": .profileEnrollment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessPolicy: "ACCESS_POLICY"
        case .mfaEnroll: "MFA_ENROLL"
        case .oktaSignOn: "OKTA_SIGN_ON"
        case .profileEnrollment: "PROFILE_ENROLLMENT"
        case .other(let value): value
        }
    }
}

extension Okta.SimulatePolicyEvaluations.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MATCH": .match
            case "NOT_MATCH": .notMatch
            case "UNDEFINED": .undefined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "MATCH"
        case .notMatch: "NOT_MATCH"
        case .undefined: "UNDEFINED"
        case .other(let value): value
        }
    }
}

extension Okta.SimulatePolicyEvaluations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Evaluated: Hashable, Sendable, JSON.Coded {
        public var policies: [Okta.SimulateResultPoliciesItems]?

        public init(policies: [Okta.SimulateResultPoliciesItems]? = nil) {
            self.policies = policies
        }
    }
}

extension Okta.SimulatePolicyEvaluations {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessPolicy
        case mfaEnroll
        case oktaSignOn
        case profileEnrollment
        case other(String)
    }
}

extension Okta.SimulatePolicyEvaluations {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case notMatch
        case undefined
        case other(String)
    }
}

extension Okta.SimulatePolicyEvaluations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Undefined: Hashable, Sendable, JSON.Coded {
        public var policies: [Okta.SimulateResultPoliciesItems]?

        public init(policies: [Okta.SimulateResultPoliciesItems]? = nil) {
            self.policies = policies
        }
    }
}
