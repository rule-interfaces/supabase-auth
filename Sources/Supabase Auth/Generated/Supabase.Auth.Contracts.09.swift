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
    public struct Otp: Otp.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: SupabaseAuthContracts.API.Otp.Request.CreateQuery,
                _ request: SupabaseAuthContracts.API.Otp.Request.Create
            ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Otp.Reply.Create
        }
    }
}

extension SupabaseAuthContracts.API.Otp: HTTP.Interface {}

extension SupabaseAuthContracts.API.Otp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/otp"
        HTTP.Query.form(SupabaseAuthContracts.API.Otp.Request.CreateQuery.self)
        HTTP.Body.json(SupabaseAuthContracts.API.Otp.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Otp {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Otp.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.redirectTo = redirectTo
        }
    }
}

extension SupabaseAuthContracts.API.Otp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var channel: SupabaseAuthContracts.API.Otp.Request.Create.Channel?
        public var createUser: Bool?
        public var data: JSON?
        public var codeChallengeMethod: SupabaseAuthContracts.API.Otp.Request.Create.CodeChallengeMethod?
        public var codeChallenge: String?
        public var gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            channel: SupabaseAuthContracts.API.Otp.Request.Create.Channel? = nil,
            createUser: Bool? = nil,
            data: JSON? = nil,
            codeChallengeMethod: SupabaseAuthContracts.API.Otp.Request.Create.CodeChallengeMethod? = nil,
            codeChallenge: String? = nil,
            gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
        ) {
            self.email = email
            self.phone = phone
            self.channel = channel
            self.createUser = createUser
            self.data = data
            self.codeChallengeMethod = codeChallengeMethod
            self.codeChallenge = codeChallenge
            self.gotrueMetaSecurity = gotrueMetaSecurity
        }
    }
}

extension SupabaseAuthContracts.API.Otp {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Otp.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messageId: String?

        public init(messageId: String? = nil) {
            self.messageId = messageId
        }
    }
}

extension SupabaseAuthContracts.API.Otp.Request.Create.Channel {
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

extension SupabaseAuthContracts.API.Otp.Request.Create.CodeChallengeMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "s256": .s256
            case "plain": .plain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s256: "s256"
        case .plain: "plain"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Otp.Request.Create {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case whatsapp
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Otp.Request.Create {
    public enum CodeChallengeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s256
        case plain
        case other(String)
    }
}
