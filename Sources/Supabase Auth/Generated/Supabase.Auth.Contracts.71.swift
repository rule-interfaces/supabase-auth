public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Invite: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var invite: Supabase.Auth.Path.Invite { .init(contract: contract) }
}

extension Supabase.Auth.Path.Invite {
    public func create(email: String, data: JSON? = nil) async throws(Supabase.Auth.Failure) -> Supabase.Auth.User {
        try await self.contract.invite.create(SupabaseAuthContracts.API.Invite.Request.Create(email: email, data: data))
    }
}
