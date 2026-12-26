import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialCreationOptions: Hashable, Sendable, JSON.Coded {
        public var rp: Supabase.Auth.CredentialCreationOptions.Rp
        public var user: Supabase.Auth.CredentialCreationOptions.User
        public var challenge: IETF.RFC.`4648`.Base64.URL.Bytes
        @Named("pubKeyCredParams")
        public var pubKeyCredParams: [Supabase.Auth.CredentialCreationOptions.PubKeyCredParams]
        public var timeout: Int64?
        @Named("excludeCredentials")
        public var excludeCredentials: [Supabase.Auth.PublicKeyCredentialDescriptor]?
        @Named("authenticatorSelection")
        public var authenticatorSelection: Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection?
        public var attestation: Supabase.Auth.CredentialCreationOptions.Attestation?
        @Named("attestationFormats")
        public var attestationFormats: [String]?
        public var hints: [Supabase.Auth.CredentialCreationOptions.Hints]?
        public var extensions: JSON?

        public init(
            rp: Supabase.Auth.CredentialCreationOptions.Rp,
            user: Supabase.Auth.CredentialCreationOptions.User,
            challenge: IETF.RFC.`4648`.Base64.URL.Bytes,
            pubKeyCredParams: [Supabase.Auth.CredentialCreationOptions.PubKeyCredParams],
            timeout: Int64? = nil,
            excludeCredentials: [Supabase.Auth.PublicKeyCredentialDescriptor]? = nil,
            authenticatorSelection: Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection? = nil,
            attestation: Supabase.Auth.CredentialCreationOptions.Attestation? = nil,
            attestationFormats: [String]? = nil,
            hints: [Supabase.Auth.CredentialCreationOptions.Hints]? = nil,
            extensions: JSON? = nil
        ) {
            self.rp = rp
            self.user = user
            self.challenge = challenge
            self.pubKeyCredParams = pubKeyCredParams
            self.timeout = timeout
            self.excludeCredentials = excludeCredentials
            self.authenticatorSelection = authenticatorSelection
            self.attestation = attestation
            self.attestationFormats = attestationFormats
            self.hints = hints
            self.extensions = extensions
        }
    }
}

extension Supabase.Auth.CredentialCreationOptions.User.Id {
    public static var coder: Supabase.Auth.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .bytes(try IETF.RFC.`4648`.Base64.URL.Bytes.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bytes(let value): try IETF.RFC.`4648`.Base64.URL.Bytes.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Supabase.Auth.CredentialCreationOptions.User {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case bytes(IETF.RFC.`4648`.Base64.URL.Bytes)
        indirect case text(String)
        case other(JSON)
    }
}

extension Supabase.Auth.CredentialCreationOptions.PubKeyCredParams.TypeValue {
    public var description: String { rawValue }
}

extension Supabase.Auth.CredentialCreationOptions.PubKeyCredParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case publicKey = "public-key"
    }
}

extension Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection.AuthenticatorAttachment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "platform": .platform
            case "cross-platform": .crossPlatform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .platform: "platform"
        case .crossPlatform: "cross-platform"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection.ResidentKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "preferred": .preferred
            case "discouraged": .discouraged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .preferred: "preferred"
        case .discouraged: "discouraged"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection.UserVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "preferred": .preferred
            case "discouraged": .discouraged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .preferred: "preferred"
        case .discouraged: "discouraged"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection {
    public enum AuthenticatorAttachment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case platform
        case crossPlatform
        case other(String)
    }
}

extension Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection {
    public enum ResidentKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case preferred
        case discouraged
        case other(String)
    }
}

extension Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection {
    public enum UserVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case preferred
        case discouraged
        case other(String)
    }
}

extension Supabase.Auth.CredentialCreationOptions.Attestation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "indirect": .indirect
            case "direct": .direct
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .indirect: "indirect"
        case .direct: "direct"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.CredentialCreationOptions.Hints {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "security-key": .securityKey
            case "client-device": .clientDevice
            case "hybrid": .hybrid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .securityKey: "security-key"
        case .clientDevice: "client-device"
        case .hybrid: "hybrid"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.CredentialCreationOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rp: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Supabase.Auth.CredentialCreationOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Supabase.Auth.CredentialCreationOptions.User.Id
        public var name: String
        @Named("displayName")
        public var displayName: String

        public init(id: Supabase.Auth.CredentialCreationOptions.User.Id, name: String, displayName: String) {
            self.id = id
            self.name = name
            self.displayName = displayName
        }
    }
}

extension Supabase.Auth.CredentialCreationOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PubKeyCredParams: Hashable, Sendable, JSON.Coded {
        public let type: Supabase.Auth.CredentialCreationOptions.PubKeyCredParams.TypeValue
        public var alg: Int64

        public init(alg: Int64) {
            self.alg = alg
            self.type = .publicKey
        }

        private init(type: Supabase.Auth.CredentialCreationOptions.PubKeyCredParams.TypeValue, alg: Int64) {
            self.type = type
            self.alg = alg
        }
    }
}

extension Supabase.Auth.CredentialCreationOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorSelection: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorAttachment")
        public var authenticatorAttachment: Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection.AuthenticatorAttachment?
        @Named("requireResidentKey")
        public var requireResidentKey: Bool?
        @Named("residentKey")
        public var residentKey: Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection.ResidentKey?
        @Named("userVerification")
        public var userVerification: Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection.UserVerification?

        public init(
            authenticatorAttachment: Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection.AuthenticatorAttachment? = nil,
            requireResidentKey: Bool? = nil,
            residentKey: Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection.ResidentKey? = nil,
            userVerification: Supabase.Auth.CredentialCreationOptions.AuthenticatorSelection.UserVerification? = nil
        ) {
            self.authenticatorAttachment = authenticatorAttachment
            self.requireResidentKey = requireResidentKey
            self.residentKey = residentKey
            self.userVerification = userVerification
        }
    }
}

extension Supabase.Auth.CredentialCreationOptions {
    public enum Attestation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case indirect
        case direct
        case enterprise
        case other(String)
    }
}

extension Supabase.Auth.CredentialCreationOptions {
    public enum Hints: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case securityKey
        case clientDevice
        case hybrid
        case other(String)
    }
}
