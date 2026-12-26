public import Coder
public import IETF_RFC_9562
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path.User {
    public struct Identity: Sendable {
        package let contract: SupabaseAuthContracts.API
        package let identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Supabase.Auth.Path.User {
    public func identity(_ identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Supabase.Auth.Path.User.Identity { .init(contract: contract, identityId: identityId) }
}

extension Supabase.Auth.Path.User.Identity {
    public func delete() async throws(Supabase.Auth.Failure) -> JSON { try await self.contract.user.identities.delete(identityId: self.identityId) }
}
