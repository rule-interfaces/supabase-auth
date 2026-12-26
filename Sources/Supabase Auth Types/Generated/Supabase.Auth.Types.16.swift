public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKeyCredentialDescriptor: Hashable, Sendable, JSON.Coded {
        public let type: Supabase.Auth.PublicKeyCredentialDescriptor.TypeValue
        public var id: IETF.RFC.`4648`.Base64.URL.Bytes
        public var transports: [Supabase.Auth.PublicKeyCredentialDescriptor.Transports]?

        public init(id: IETF.RFC.`4648`.Base64.URL.Bytes, transports: [Supabase.Auth.PublicKeyCredentialDescriptor.Transports]? = nil) {
            self.id = id
            self.transports = transports
            self.type = .publicKey
        }

        private init(type: Supabase.Auth.PublicKeyCredentialDescriptor.TypeValue, id: IETF.RFC.`4648`.Base64.URL.Bytes, transports: [Supabase.Auth.PublicKeyCredentialDescriptor.Transports]?) {
            self.type = type
            self.id = id
            self.transports = transports
        }
    }
}

extension Supabase.Auth.PublicKeyCredentialDescriptor.TypeValue {
    public var description: String { rawValue }
}

extension Supabase.Auth.PublicKeyCredentialDescriptor.Transports {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usb": .usb
            case "nfc": .nfc
            case "ble": .ble
            case "internal": .`internal`
            case "hybrid": .hybrid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usb: "usb"
        case .nfc: "nfc"
        case .ble: "ble"
        case .`internal`: "internal"
        case .hybrid: "hybrid"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.PublicKeyCredentialDescriptor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case publicKey = "public-key"
    }
}

extension Supabase.Auth.PublicKeyCredentialDescriptor {
    public enum Transports: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usb
        case nfc
        case ble
        case `internal`
        case hybrid
        case other(String)
    }
}
