public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnChallengeResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Supabase.Auth.WebAuthnChallengeResponse.TypeValue
        public var webauthn: Supabase.Auth.WebAuthnChallengeResponse.Webauthn
        public var expiresAt: Int64?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, webauthn: Supabase.Auth.WebAuthnChallengeResponse.Webauthn, expiresAt: Int64? = nil) {
            self.id = id
            self.webauthn = webauthn
            self.expiresAt = expiresAt
            self.type = .webauthn
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Supabase.Auth.WebAuthnChallengeResponse.TypeValue,
            webauthn: Supabase.Auth.WebAuthnChallengeResponse.Webauthn,
            expiresAt: Int64?
        ) {
            self.id = id
            self.type = type
            self.webauthn = webauthn
            self.expiresAt = expiresAt
        }
    }
}

extension Supabase.Auth.WebAuthnChallengeResponse.TypeValue {
    public var description: String { rawValue }
}

extension Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create.TypeValue {
    public var description: String { rawValue }
}

extension Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case create
    }
}

extension Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialOptions: Hashable, Sendable, JSON.Coded {
        @Named("publicKey")
        public var publicKey: Supabase.Auth.CredentialCreationOptions

        public init(publicKey: Supabase.Auth.CredentialCreationOptions) {
            self.publicKey = publicKey
        }
    }
}

extension Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request.TypeValue {
    public var description: String { rawValue }
}

extension Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case request
    }
}

extension Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialOptions: Hashable, Sendable, JSON.Coded {
        @Named("publicKey")
        public var publicKey: Supabase.Auth.CredentialRequestOptions

        public init(publicKey: Supabase.Auth.CredentialRequestOptions) {
            self.publicKey = publicKey
        }
    }
}

extension Supabase.Auth.WebAuthnChallengeResponse.Webauthn {
    public static var coder: Supabase.Auth.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("create") { return .create(try Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("request") { return .request(try Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .create(let value): try Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create.coder.json(value)
                case .request(let value): try Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Supabase.Auth.WebAuthnChallengeResponse.Webauthn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let type: Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create.TypeValue
        public var credentialOptions: Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create.CredentialOptions

        public init(credentialOptions: Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create.CredentialOptions) {
            self.credentialOptions = credentialOptions
            self.type = .create
        }

        private init(type: Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create.TypeValue, credentialOptions: Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create.CredentialOptions) {
            self.type = type
            self.credentialOptions = credentialOptions
        }
    }
}

extension Supabase.Auth.WebAuthnChallengeResponse.Webauthn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public let type: Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request.TypeValue
        public var credentialOptions: Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request.CredentialOptions

        public init(credentialOptions: Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request.CredentialOptions) {
            self.credentialOptions = credentialOptions
            self.type = .request
        }

        private init(type: Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request.TypeValue, credentialOptions: Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request.CredentialOptions) {
            self.type = type
            self.credentialOptions = credentialOptions
        }
    }
}

extension Supabase.Auth.WebAuthnChallengeResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webauthn
    }
}

extension Supabase.Auth.WebAuthnChallengeResponse {
    public enum Webauthn: Hashable, Sendable, JSON.Coded {
        indirect case create(Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Create)
        indirect case request(Supabase.Auth.WebAuthnChallengeResponse.Webauthn.Request)
        case other(JSON)
    }
}
