public import JSON
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLAttributeMapping: Hashable, Sendable, JSON.Coded {
        public var keys: [String: Supabase.Auth.SAMLAttributeMapping.Keys]?

        public init(keys: [String: Supabase.Auth.SAMLAttributeMapping.Keys]? = nil) {
            self.keys = keys
        }
    }
}

extension Supabase.Auth.SAMLAttributeMapping.Keys.Default {
    public static var coder: Supabase.Auth.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Supabase.Auth.SAMLAttributeMapping.Keys {
    public enum Default: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Supabase.Auth.SAMLAttributeMapping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keys: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var names: [String]?
        public var `default`: Supabase.Auth.SAMLAttributeMapping.Keys.Default?

        public init(name: String? = nil, names: [String]? = nil, default: Supabase.Auth.SAMLAttributeMapping.Keys.Default? = nil) {
            self.name = name
            self.names = names
            self.`default` = `default`
        }
    }
}
