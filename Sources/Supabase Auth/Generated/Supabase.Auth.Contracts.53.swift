public import Coder
public import Email
public import IETF_RFC_3986
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Magiclink: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var magiclink: Supabase.Auth.Path.Magiclink { .init(contract: contract) }
}

extension Supabase.Auth.Path.Magiclink {
    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        data: JSON? = nil,
        gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
    ) async throws(Supabase.Auth.Failure) -> JSON {
        try await self.contract.magiclink.create(
            SupabaseAuthContracts.API.Magiclink.Request.CreateQuery(redirectTo: redirectTo),
            SupabaseAuthContracts.API.Magiclink.Request.Create(email: email, data: data, gotrueMetaSecurity: gotrueMetaSecurity)
        )
    }
}
