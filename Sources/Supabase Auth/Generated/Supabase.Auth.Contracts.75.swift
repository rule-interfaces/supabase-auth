public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin {
    public struct Users: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Admin {
    public var users: Supabase.Auth.Path.Admin.Users { .init(contract: contract) }
}

extension Supabase.Auth.Path.Admin.Users {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Admin.Users.Reply.List {
        try await self.contract.admin.users.list(SupabaseAuthContracts.API.Admin.Users.Request.ListQuery(page: page, perPage: perPage))
    }
}
