public import Coder
public import Email
public import IETF_RFC_3986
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
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        phone: String? = nil,
        type: SupabaseAuthContracts.API.Resend.Request.Create.TypeValue? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.Resend.Request.Create.CodeChallengeMethod? = nil,
        gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Resend.Reply.Create {
        try await self.contract.resend.create(
            SupabaseAuthContracts.API.Resend.Request.CreateQuery(redirectTo: redirectTo),
            SupabaseAuthContracts.API.Resend.Request.Create(
                email: email,
                phone: phone,
                type: type,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                gotrueMetaSecurity: gotrueMetaSecurity
            )
        )
    }
}
