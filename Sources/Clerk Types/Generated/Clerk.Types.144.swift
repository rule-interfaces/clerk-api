public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogSchemaField: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var type: Clerk.LogSchemaField.TypeValue
        public var optional: Bool
        public var `enum`: [String]?

        public init(path: String, type: Clerk.LogSchemaField.TypeValue, optional: Bool, enum: [String]? = nil) {
            self.path = path
            self.type = type
            self.optional = optional
            self.`enum` = `enum`
        }
    }
}

extension Clerk.LogSchemaField.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "boolean": .boolean
            case "integer": .integer
            case "number": .number
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .boolean: "boolean"
        case .integer: "integer"
        case .number: "number"
        case .other(let value): value
        }
    }
}

extension Clerk.LogSchemaField {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case integer
        case number
        case other(String)
    }
}
