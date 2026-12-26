public import Coder
public import Email
public import IETF_RFC_3986
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin {
    public struct GenerateLink: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Admin {
    public var generateLink: Supabase.Auth.Path.Admin.GenerateLink { .init(contract: contract) }
}

extension Supabase.Auth.Path.Admin.GenerateLink {
    public func create(
        type: SupabaseAuthContracts.API.Admin.GenerateLink.Request.Create.TypeValue,
        email: Coder::Coder.Text<Email::Email.Address>,
        newEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        password: String? = nil,
        data: JSON? = nil,
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Admin.GenerateLink.Reply.Create {
        try await self.contract.admin.generateLink.create(
            SupabaseAuthContracts.API.Admin.GenerateLink.Request.Create(type: type, email: email, newEmail: newEmail, password: password, data: data, redirectTo: redirectTo)
        )
    }
}
