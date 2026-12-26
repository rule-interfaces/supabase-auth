public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.User.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grants: Grants.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Supabase.Auth.Failure) -> [SupabaseAuthContracts.API.User.Oauth.Grants.Reply.List]
            func delete(_ query: SupabaseAuthContracts.API.User.Oauth.Grants.Request.DeleteQuery) async throws(Supabase.Auth.Failure)
        }
    }
}

extension SupabaseAuthContracts.API.User.Oauth.Grants: HTTP.Interface {}

extension SupabaseAuthContracts.API.User.Oauth.Grants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/user/oauth/grants"
    }
}

extension SupabaseAuthContracts.API.User.Oauth.Grants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/v1/user/oauth/grants"
        HTTP.Query.form(SupabaseAuthContracts.API.User.Oauth.Grants.Request.DeleteQuery.self)
    }
}

extension SupabaseAuthContracts.API.User.Oauth.Grants {
    public enum Request {}
}

extension SupabaseAuthContracts.API.User.Oauth.Grants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.clientId = clientId
        }
    }
}

extension SupabaseAuthContracts.API.User.Oauth.Grants {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.User.Oauth.Grants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var client: SupabaseAuthContracts.API.User.Oauth.Grants.Reply.List.Client?
        public var scopes: [String]?
        public var grantedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(client: SupabaseAuthContracts.API.User.Oauth.Grants.Reply.List.Client? = nil, scopes: [String]? = nil, grantedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.client = client
            self.scopes = scopes
            self.grantedAt = grantedAt
        }
    }
}

extension SupabaseAuthContracts.API.User.Oauth.Grants.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Client: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.name = name
            self.uri = uri
            self.logoUri = logoUri
        }
    }
}
