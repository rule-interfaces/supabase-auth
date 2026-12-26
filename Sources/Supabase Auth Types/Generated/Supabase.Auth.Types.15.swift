import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialRequestOptions: Hashable, Sendable, JSON.Coded {
        public var challenge: IETF.RFC.`4648`.Base64.URL.Bytes
        public var timeout: Int64?
        @Named("rpId")
        public var rpId: String?
        @Named("allowCredentials")
        public var allowCredentials: [Supabase.Auth.PublicKeyCredentialDescriptor]?
        @Named("userVerification")
        public var userVerification: Supabase.Auth.CredentialRequestOptions.UserVerification?
        public var hints: [Supabase.Auth.CredentialRequestOptions.Hints]?
        public var extensions: JSON?

        public init(
            challenge: IETF.RFC.`4648`.Base64.URL.Bytes,
            timeout: Int64? = nil,
            rpId: String? = nil,
            allowCredentials: [Supabase.Auth.PublicKeyCredentialDescriptor]? = nil,
            userVerification: Supabase.Auth.CredentialRequestOptions.UserVerification? = nil,
            hints: [Supabase.Auth.CredentialRequestOptions.Hints]? = nil,
            extensions: JSON? = nil
        ) {
            self.challenge = challenge
            self.timeout = timeout
            self.rpId = rpId
            self.allowCredentials = allowCredentials
            self.userVerification = userVerification
            self.hints = hints
            self.extensions = extensions
        }
    }
}

extension Supabase.Auth.CredentialRequestOptions.UserVerification {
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

extension Supabase.Auth.CredentialRequestOptions.Hints {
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

extension Supabase.Auth.CredentialRequestOptions {
    public enum UserVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case preferred
        case discouraged
        case other(String)
    }
}

extension Supabase.Auth.CredentialRequestOptions {
    public enum Hints: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case securityKey
        case clientDevice
        case hybrid
        case other(String)
    }
}
