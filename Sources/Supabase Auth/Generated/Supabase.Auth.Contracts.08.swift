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
    public struct Magiclink: Magiclink.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseAuthContracts.API.Magiclink.Request.Create) async throws(Supabase.Auth.Failure) -> JSON
        }
    }
}

extension SupabaseAuthContracts.API.Magiclink: HTTP.Interface {}

extension SupabaseAuthContracts.API.Magiclink.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/magiclink"
        HTTP.Body.json(SupabaseAuthContracts.API.Magiclink.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Magiclink {
    public enum Request {}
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
