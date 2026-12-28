public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UIElement: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var options: Okta.UIElement.Options?
        public var scope: String?
        public var type: String?

        public init(label: String? = nil, options: Okta.UIElement.Options? = nil, scope: String? = nil, type: String? = nil) {
            self.label = label
            self.options = options
            self.scope = scope
            self.type = type
        }
    }
}

extension Okta.UIElement.Options.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "radio": .radio
            case "select": .select
            case "checkbox": .checkbox
            case "radio_yes_no": .radioYesNo
            case "radio_true_false": .radioTrueFalse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .radio: "radio"
        case .select: "select"
        case .checkbox: "checkbox"
        case .radioYesNo: "radio_yes_no"
        case .radioTrueFalse: "radio_true_false"
        case .other(let value): value
        }
    }
}

extension Okta.UIElement.Options {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case radio
        case select
        case checkbox
        case radioYesNo
        case radioTrueFalse
        case other(String)
    }
}

extension Okta.UIElement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var format: Okta.UIElement.Options.Format?

        public init(format: Okta.UIElement.Options.Format? = nil) {
            self.format = format
        }
    }
}
