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
    public struct Invite: Invite.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseAuthContracts.API.Invite.Request.Create) async throws(Supabase.Auth.Failure) -> Supabase.Auth.User
        }
    }
}

extension SupabaseAuthContracts.API.Invite: HTTP.Interface {}

extension SupabaseAuthContracts.API.Invite.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/invite"
        HTTP.Body.json(SupabaseAuthContracts.API.Invite.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Invite {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Invite.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var data: JSON?

        public init(email: String, data: JSON? = nil) {
            self.email = email
            self.data = data
        }
    }
}
