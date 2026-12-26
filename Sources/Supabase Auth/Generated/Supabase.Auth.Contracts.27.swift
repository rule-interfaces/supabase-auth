public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audit: Audit.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SupabaseAuthContracts.API.Admin.Audit.Request.ListQuery) async throws(Supabase.Auth.Failure) -> [SupabaseAuthContracts.API.Admin.Audit.Reply.List]
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Audit: HTTP.Interface {}

extension SupabaseAuthContracts.API.Admin.Audit.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/admin/audit"
        HTTP.Query.form(SupabaseAuthContracts.API.Admin.Audit.Request.ListQuery.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Audit {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Admin.Audit.Request {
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

extension SupabaseAuthContracts.API.Admin.Audit {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Admin.Audit.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var payload: SupabaseAuthContracts.API.Admin.Audit.Reply.List.Payload?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipAddress: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            payload: SupabaseAuthContracts.API.Admin.Audit.Reply.List.Payload? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipAddress: String? = nil
        ) {
            self.id = id
            self.payload = payload
            self.createdAt = createdAt
            self.ipAddress = ipAddress
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Audit.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var actorId: String?
        public var actorViaSso: Bool?
        public var actorUsername: String?
        public var actorName: String?
        public var traits: JSON?
        public var action: String?
        public var logType: String?

        public init(actorId: String? = nil, actorViaSso: Bool? = nil, actorUsername: String? = nil, actorName: String? = nil, traits: JSON? = nil, action: String? = nil, logType: String? = nil) {
            self.actorId = actorId
            self.actorViaSso = actorViaSso
            self.actorUsername = actorUsername
            self.actorName = actorName
            self.traits = traits
            self.action = action
            self.logType = logType
        }
    }
}
