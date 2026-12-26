public import Coder
public import Email
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Resend: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var resend: Supabase.Auth.Path.Resend { .init(contract: contract) }
}

extension Supabase.Auth.Path.Resend {
    public func create(
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        phone: String? = nil,
        type: SupabaseAuthContracts.API.Resend.Request.Create.TypeValue? = nil,
        gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Resend.Reply.Create {
        try await self.contract.resend.create(SupabaseAuthContracts.API.Resend.Request.Create(email: email, phone: phone, type: type, gotrueMetaSecurity: gotrueMetaSecurity))
    }
}
