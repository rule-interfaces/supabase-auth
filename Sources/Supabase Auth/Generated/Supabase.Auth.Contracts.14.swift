public import Coder
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var identities: SupabaseAuthContracts.API.User.Identities { get }
            var oauth: SupabaseAuthContracts.API.User.Oauth { get }
            func get() async throws(Supabase.Auth.Failure) -> Supabase.Auth.User
            func update(_ query: SupabaseAuthContracts.API.User.Request.UpdateQuery, _ request: SupabaseAuthContracts.API.User.Request.Update) async throws(Supabase.Auth.Failure) -> Supabase.Auth.User
        }
    }
}

extension SupabaseAuthContracts.API.User: HTTP.Interface {}

extension SupabaseAuthContracts.API.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/user"
    }
}

extension SupabaseAuthContracts.API.User.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "auth/v1/user"
        HTTP.Query.form(SupabaseAuthContracts.API.User.Request.UpdateQuery.self)
        HTTP.Body.json(SupabaseAuthContracts.API.User.Request.Update.self)
    }
}

extension SupabaseAuthContracts.API.User {
    public enum Request {}
}

extension SupabaseAuthContracts.API.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.redirectTo = redirectTo
        }
    }
}

extension SupabaseAuthContracts.API.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var password: String?
        public var currentPassword: String?
        public var nonce: String?
        public var data: JSON?
        public var appMetadata: JSON?
        public var channel: SupabaseAuthContracts.API.User.Request.Update.Channel?
        public var codeChallenge: String?
        public var codeChallengeMethod: SupabaseAuthContracts.API.User.Request.Update.CodeChallengeMethod?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            password: String? = nil,
            currentPassword: String? = nil,
            nonce: String? = nil,
            data: JSON? = nil,
            appMetadata: JSON? = nil,
            channel: SupabaseAuthContracts.API.User.Request.Update.Channel? = nil,
            codeChallenge: String? = nil,
            codeChallengeMethod: SupabaseAuthContracts.API.User.Request.Update.CodeChallengeMethod? = nil
        ) {
            self.email = email
            self.phone = phone
            self.password = password
            self.currentPassword = currentPassword
            self.nonce = nonce
            self.data = data
            self.appMetadata = appMetadata
            self.channel = channel
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
        }
    }
}

extension SupabaseAuthContracts.API.User.Request.Update.Channel {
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

extension SupabaseAuthContracts.API.User.Request.Update.CodeChallengeMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plain": .plain
            case "s256": .s256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plain: "plain"
        case .s256: "s256"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.User.Request.Update {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case whatsapp
        case other(String)
    }
}

extension SupabaseAuthContracts.API.User.Request.Update {
    public enum CodeChallengeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plain
        case s256
        case other(String)
    }
}
