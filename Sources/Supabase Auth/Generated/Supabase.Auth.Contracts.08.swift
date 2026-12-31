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
    public struct Magiclink: Magiclink.Interface, Sendable {
        public protocol Interface {
            func create(_ query: SupabaseAuthContracts.API.Magiclink.Request.CreateQuery, _ request: SupabaseAuthContracts.API.Magiclink.Request.Create) async throws(Supabase.Auth.Failure) -> JSON
        }
    }
}

extension SupabaseAuthContracts.API.Magiclink: HTTP.Interface {}

extension SupabaseAuthContracts.API.Magiclink.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/magiclink"
        HTTP.Query.form(SupabaseAuthContracts.API.Magiclink.Request.CreateQuery.self)
        HTTP.Body.json(SupabaseAuthContracts.API.Magiclink.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Magiclink {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Magiclink.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.redirectTo = redirectTo
        }
    }
}

extension SupabaseAuthContracts.API.Magiclink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var data: JSON?
        public var gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity?

        public init(email: Coder::Coder.Text<Email::Email.Address>, data: JSON? = nil, gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil) {
            self.email = email
            self.data = data
            self.gotrueMetaSecurity = gotrueMetaSecurity
        }
    }
}
