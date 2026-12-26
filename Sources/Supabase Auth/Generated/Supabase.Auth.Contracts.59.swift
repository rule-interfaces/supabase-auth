public import Coder
public import IETF_RFC_9562
public import Supabase_Auth_Types

extension Supabase.Auth.Path.User.Oauth {
    public struct Grants: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.User.Oauth {
    public var grants: Supabase.Auth.Path.User.Oauth.Grants { .init(contract: contract) }
}

extension Supabase.Auth.Path.User.Oauth.Grants {
    public func list() async throws(Supabase.Auth.Failure) -> [SupabaseAuthContracts.API.User.Oauth.Grants.Reply.List] { try await self.contract.user.oauth.grants.list() }

    public func delete(clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Supabase.Auth.Failure) {
        try await self.contract.user.oauth.grants.delete(SupabaseAuthContracts.API.User.Oauth.Grants.Request.DeleteQuery(clientId: clientId))
    }
}
