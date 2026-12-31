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
    public struct Resend: Resend.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: SupabaseAuthContracts.API.Resend.Request.CreateQuery,
                _ request: SupabaseAuthContracts.API.Resend.Request.Create
            ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Resend.Reply.Create
        }
    }
}

extension SupabaseAuthContracts.API.Resend: HTTP.Interface {}

extension SupabaseAuthContracts.API.Resend.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/resend"
        HTTP.Query.form(SupabaseAuthContracts.API.Resend.Request.CreateQuery.self)
        HTTP.Body.json(SupabaseAuthContracts.API.Resend.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Resend {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Resend.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.redirectTo = redirectTo
        }
    }
}

extension SupabaseAuthContracts.API.Resend.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var type: SupabaseAuthContracts.API.Resend.Request.Create.TypeValue?
        public var codeChallenge: String?
        public var codeChallengeMethod: SupabaseAuthContracts.API.Resend.Request.Create.CodeChallengeMethod?
        public var gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            type: SupabaseAuthContracts.API.Resend.Request.Create.TypeValue? = nil,
            codeChallenge: String? = nil,
            codeChallengeMethod: SupabaseAuthContracts.API.Resend.Request.Create.CodeChallengeMethod? = nil,
            gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
        ) {
            self.email = email
            self.phone = phone
            self.type = type
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.gotrueMetaSecurity = gotrueMetaSecurity
        }
    }
}

extension SupabaseAuthContracts.API.Resend {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Resend.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messageId: String?

        public init(messageId: String? = nil) {
            self.messageId = messageId
        }
    }
}

extension SupabaseAuthContracts.API.Resend.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signup": .signup
            case "email_change": .emailChange
            case "sms": .sms
            case "phone_change": .phoneChange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signup: "signup"
        case .emailChange: "email_change"
        case .sms: "sms"
        case .phoneChange: "phone_change"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Resend.Request.Create.CodeChallengeMethod {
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

extension SupabaseAuthContracts.API.Resend.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signup
        case emailChange
        case sms
        case phoneChange
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Resend.Request.Create {
    public enum CodeChallengeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plain
        case s256
        case other(String)
    }
}
