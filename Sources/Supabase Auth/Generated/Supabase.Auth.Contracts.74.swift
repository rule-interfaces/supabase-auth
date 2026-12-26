public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin {
    public struct Audit: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Admin {
    public var audit: Supabase.Auth.Path.Admin.Audit { .init(contract: contract) }
}

extension Supabase.Auth.Path.Admin.Audit {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Supabase.Auth.Failure) -> [SupabaseAuthContracts.API.Admin.Audit.Reply.List] {
        try await self.contract.admin.audit.list(SupabaseAuthContracts.API.Admin.Audit.Request.ListQuery(page: page, perPage: perPage))
    }
}
