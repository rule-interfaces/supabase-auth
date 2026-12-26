public import Coder
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var factors: SupabaseAuthContracts.API.Admin.Users.Factors { get }
            func list(_ query: SupabaseAuthContracts.API.Admin.Users.Request.ListQuery) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Admin.Users.Reply.List
            func get(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Supabase.Auth.Failure) -> Supabase.Auth.User
            func update(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: SupabaseAuthContracts.API.Admin.Users.Request.Update) async throws(Supabase.Auth.Failure) -> Supabase.Auth.User
            func delete(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: SupabaseAuthContracts.API.Admin.Users.Request.Delete) async throws(Supabase.Auth.Failure) -> JSON
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Users: HTTP.Interface {}

extension SupabaseAuthContracts.API.Admin.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/admin/users"
        HTTP.Query.form(SupabaseAuthContracts.API.Admin.Users.Request.ListQuery.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/admin/users"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "auth/v1/admin/users"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(SupabaseAuthContracts.API.Admin.Users.Request.Update.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/v1/admin/users"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(SupabaseAuthContracts.API.Admin.Users.Request.Delete.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Users {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Admin.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var aud: String?
        public var role: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var password: String?
        public var passwordHash: String?
        public var emailConfirm: Bool?
        public var phoneConfirm: Bool?
        public var userMetadata: JSON?
        public var appMetadata: JSON?
        public var banDuration: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            aud: String? = nil,
            role: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            password: String? = nil,
            passwordHash: String? = nil,
            emailConfirm: Bool? = nil,
            phoneConfirm: Bool? = nil,
            userMetadata: JSON? = nil,
            appMetadata: JSON? = nil,
            banDuration: String? = nil
        ) {
            self.id = id
            self.aud = aud
            self.role = role
            self.email = email
            self.phone = phone
            self.password = password
            self.passwordHash = passwordHash
            self.emailConfirm = emailConfirm
            self.phoneConfirm = phoneConfirm
            self.userMetadata = userMetadata
            self.appMetadata = appMetadata
            self.banDuration = banDuration
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var shouldSoftDelete: Bool?

        public init(shouldSoftDelete: Bool? = nil) {
            self.shouldSoftDelete = shouldSoftDelete
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Users {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Admin.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var aud: String?
        public var users: [Supabase.Auth.User]?

        public init(aud: String? = nil, users: [Supabase.Auth.User]? = nil) {
            self.aud = aud
            self.users = users
        }
    }
}
