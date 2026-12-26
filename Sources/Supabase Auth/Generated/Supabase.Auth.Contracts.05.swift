public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signup: Signup.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseAuthContracts.API.Signup.Request.Create) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Signup.Reply.Create
        }
    }
}

extension SupabaseAuthContracts.API.Signup: HTTP.Interface {}

extension SupabaseAuthContracts.API.Signup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/signup"
        HTTP.Body.json(SupabaseAuthContracts.API.Signup.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Signup {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Signup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var channel: SupabaseAuthContracts.API.Signup.Request.Create.Channel?
        public var password: String?
        public var data: JSON?
        public var codeChallenge: String?
        public var codeChallengeMethod: SupabaseAuthContracts.API.Signup.Request.Create.CodeChallengeMethod?
        public var gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            channel: SupabaseAuthContracts.API.Signup.Request.Create.Channel? = nil,
            password: String? = nil,
            data: JSON? = nil,
            codeChallenge: String? = nil,
            codeChallengeMethod: SupabaseAuthContracts.API.Signup.Request.Create.CodeChallengeMethod? = nil,
            gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
        ) {
            self.email = email
            self.phone = phone
            self.channel = channel
            self.password = password
            self.data = data
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.gotrueMetaSecurity = gotrueMetaSecurity
        }
    }
}

extension SupabaseAuthContracts.API.Signup {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Signup.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case accessTokenResponse(Supabase.Auth.AccessTokenResponse)
        indirect case user(Supabase.Auth.User)
        case other(JSON)
    }
}

extension SupabaseAuthContracts.API.Signup.Request.Create.Channel {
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

extension SupabaseAuthContracts.API.Signup.Request.Create.CodeChallengeMethod {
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

extension SupabaseAuthContracts.API.Signup.Request.Create {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case whatsapp
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Signup.Request.Create {
    public enum CodeChallengeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plain
        case s256
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Signup.Reply.Create {
    public static var coder: Supabase.Auth.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Supabase.Auth.has(json, ["id"]) { return .user(try Supabase.Auth.User.coder.parse(json: json)) }
                if json.isObject { return .accessTokenResponse(try Supabase.Auth.AccessTokenResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessTokenResponse(let value): try Supabase.Auth.AccessTokenResponse.coder.json(value)
                case .user(let value): try Supabase.Auth.User.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
