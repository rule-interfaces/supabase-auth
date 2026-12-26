public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: SupabaseAuthContracts.API.Verify.Request.GetQuery
            ) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Verify.Reply.GetHeaders, HTTP.Reply.Nothing>
            func create(_ request: SupabaseAuthContracts.API.Verify.Request.Create) async throws(Supabase.Auth.Failure) -> Supabase.Auth.AccessTokenResponse
        }
    }
}

extension SupabaseAuthContracts.API.Verify: HTTP.Interface {}

extension SupabaseAuthContracts.API.Verify.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/verify"
        HTTP.Query.form(SupabaseAuthContracts.API.Verify.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseAuthContracts.API.Verify.Reply.GetHeaders>, HTTP.Reply.Nothing>, Supabase.Auth.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseAuthContracts.API.Verify.Reply.GetHeaders.self), HTTP.Reply.Nothing(), redirects: true), or: Supabase.Auth.Failure.refusal)
    }
}

extension SupabaseAuthContracts.API.Verify.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/verify"
        HTTP.Body.json(SupabaseAuthContracts.API.Verify.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Verify {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Verify.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var token: String
        public var type: SupabaseAuthContracts.API.Verify.Request.GetQuery.TypeValue
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(token: String, type: SupabaseAuthContracts.API.Verify.Request.GetQuery.TypeValue, redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.token = token
            self.type = type
            self.redirectTo = redirectTo
        }
    }
}

extension SupabaseAuthContracts.API.Verify.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: SupabaseAuthContracts.API.Verify.Request.Create.TypeValue?
        public var token: String?
        public var tokenHash: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            type: SupabaseAuthContracts.API.Verify.Request.Create.TypeValue? = nil,
            token: String? = nil,
            tokenHash: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.type = type
            self.token = token
            self.tokenHash = tokenHash
            self.email = email
            self.phone = phone
            self.redirectTo = redirectTo
        }
    }
}

extension SupabaseAuthContracts.API.Verify {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Verify.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension SupabaseAuthContracts.API.Verify.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension SupabaseAuthContracts.API.Verify.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case signup
        case invite
        case recovery
        case magiclink
        case emailChange = "email_change"
        case email
    }
}

extension SupabaseAuthContracts.API.Verify.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseAuthContracts.API.Verify.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension SupabaseAuthContracts.API.Verify.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signup": .signup
            case "recovery": .recovery
            case "invite": .invite
            case "magiclink": .magiclink
            case "email_change": .emailChange
            case "sms": .sms
            case "phone_change": .phoneChange
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signup: "signup"
        case .recovery: "recovery"
        case .invite: "invite"
        case .magiclink: "magiclink"
        case .emailChange: "email_change"
        case .sms: "sms"
        case .phoneChange: "phone_change"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Verify.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signup
        case recovery
        case invite
        case magiclink
        case emailChange
        case sms
        case phoneChange
        case email
        case other(String)
    }
}
