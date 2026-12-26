public import Coder
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Factors: Factors.Interface, Sendable {
        public protocol Interface {
            var recoveryCodes: SupabaseAuthContracts.API.Factors.RecoveryCodes { get }
            func create(_ request: SupabaseAuthContracts.API.Factors.Request.Create) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Factors.Reply.Create
            func challenge(
                factorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: SupabaseAuthContracts.API.Factors.Request.Challenge
            ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Factors.Reply.Challenge
            func verify(
                factorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: SupabaseAuthContracts.API.Factors.Request.Verify
            ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.AccessTokenResponse
            func delete(factorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Factors.Reply.Delete
        }
    }
}

extension SupabaseAuthContracts.API.Factors: HTTP.Interface {}

extension SupabaseAuthContracts.API.Factors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/factors"
        HTTP.Body.json(SupabaseAuthContracts.API.Factors.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Factors.Challenge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/factors"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "challenge"
        HTTP.Body.json(SupabaseAuthContracts.API.Factors.Request.Challenge.self)
    }
}

extension SupabaseAuthContracts.API.Factors.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("auth/v1/factors/recovery-codes/verify")
        "auth/v1/factors"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "verify"
        HTTP.Body.json(SupabaseAuthContracts.API.Factors.Request.Verify.self)
    }
}

extension SupabaseAuthContracts.API.Factors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("auth/v1/factors/recovery-codes")
        "auth/v1/factors"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension SupabaseAuthContracts.API.Factors {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Factors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var factorType: SupabaseAuthContracts.API.Factors.Request.Create.FactorType
        public var friendlyName: String?
        public var issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var phone: String?

        public init(factorType: SupabaseAuthContracts.API.Factors.Request.Create.FactorType, friendlyName: String? = nil, issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, phone: String? = nil) {
            self.factorType = factorType
            self.friendlyName = friendlyName
            self.issuer = issuer
            self.phone = phone
        }
    }
}

extension SupabaseAuthContracts.API.Factors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Challenge: Hashable, Sendable, JSON.Coded {
        public var channel: SupabaseAuthContracts.API.Factors.Request.Challenge.Channel?

        public init(channel: SupabaseAuthContracts.API.Factors.Request.Challenge.Channel? = nil) {
            self.channel = channel
        }
    }
}

extension SupabaseAuthContracts.API.Factors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        public var challengeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var code: String?
        public var webauthn: SupabaseAuthContracts.API.Factors.Request.Verify.Webauthn?

        public init(challengeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, code: String? = nil, webauthn: SupabaseAuthContracts.API.Factors.Request.Verify.Webauthn? = nil) {
            self.challengeId = challengeId
            self.code = code
            self.webauthn = webauthn
        }
    }
}

extension SupabaseAuthContracts.API.Factors {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Factors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: SupabaseAuthContracts.API.Factors.Reply.Create.TypeValue?
        public var totp: SupabaseAuthContracts.API.Factors.Reply.Create.Totp?
        public var phone: String?

        public init(id: String? = nil, type: SupabaseAuthContracts.API.Factors.Reply.Create.TypeValue? = nil, totp: SupabaseAuthContracts.API.Factors.Reply.Create.Totp? = nil, phone: String? = nil) {
            self.id = id
            self.type = type
            self.totp = totp
            self.phone = phone
        }
    }
}

extension SupabaseAuthContracts.API.Factors.Reply {
    public enum Challenge: Hashable, Sendable, JSON.Coded {
        indirect case totpPhoneChallengeResponse(Supabase.Auth.TOTPPhoneChallengeResponse)
        indirect case webAuthnChallengeResponse(Supabase.Auth.WebAuthnChallengeResponse)
        case other(JSON)
    }
}

extension SupabaseAuthContracts.API.Factors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.id = id
        }
    }
}

extension SupabaseAuthContracts.API.Factors.Request.Create.FactorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "totp": .totp
            case "phone": .phone
            case "webauthn": .webauthn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .totp: "totp"
        case .phone: "phone"
        case .webauthn: "webauthn"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Factors.Request.Create {
    public enum FactorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case totp
        case phone
        case webauthn
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Factors.Reply.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "totp": .totp
            case "phone": .phone
            case "webauthn": .webauthn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .totp: "totp"
        case .phone: "phone"
        case .webauthn: "webauthn"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Factors.Reply.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case totp
        case phone
        case webauthn
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Factors.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totp: Hashable, Sendable, JSON.Coded {
        public var qrCode: String?
        public var secret: String?
        public var uri: String?

        public init(qrCode: String? = nil, secret: String? = nil, uri: String? = nil) {
            self.qrCode = qrCode
            self.secret = secret
            self.uri = uri
        }
    }
}

extension SupabaseAuthContracts.API.Factors.Request.Challenge.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sms": .sms
            case "whatsapp": .whatsapp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "sms"
        case .whatsapp: "whatsapp"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Factors.Request.Challenge {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case whatsapp
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Factors.Reply.Challenge {
    public static var coder: Supabase.Auth.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("webauthn") { return .webAuthnChallengeResponse(try Supabase.Auth.WebAuthnChallengeResponse.coder.parse(json: json)) }
                if json.isObject && Supabase.Auth.has(json, ["id", "type", "expires_at"]) { return .totpPhoneChallengeResponse(try Supabase.Auth.TOTPPhoneChallengeResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .totpPhoneChallengeResponse(let value): try Supabase.Auth.TOTPPhoneChallengeResponse.coder.json(value)
                case .webAuthnChallengeResponse(let value): try Supabase.Auth.WebAuthnChallengeResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension SupabaseAuthContracts.API.Factors.Request.Verify.Webauthn.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "request": .request
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .request: "request"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Factors.Request.Verify.Webauthn {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case request
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Factors.Request.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webauthn: Hashable, Sendable, JSON.Coded {
        public var type: SupabaseAuthContracts.API.Factors.Request.Verify.Webauthn.TypeValue
        public var credentialResponse: JSON

        public init(type: SupabaseAuthContracts.API.Factors.Request.Verify.Webauthn.TypeValue, credentialResponse: JSON) {
            self.type = type
            self.credentialResponse = credentialResponse
        }
    }
}
