public import IETF_RFC_9110
public import Supabase

extension Supabase.Auth {
    @frozen public struct Key: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Supabase.Auth.Key: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Supabase.Auth.Key: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Supabase.Auth.Key {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "apikey") }
}
