public import Coder
public import Domain
public import IETF_RFC_3986
public import IETF_RFC_9562
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Sso: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var sso: Supabase.Auth.Path.Sso { .init(contract: contract) }
}

extension Supabase.Auth.Path.Sso {
    public func create(
        domain: Coder::Coder.Text<Domain::Domain>? = nil,
        providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        skipHttpRedirect: Bool? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.Sso.Request.Create.CodeChallengeMethod? = nil,
        gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Sso.Reply.Create {
        try await self.contract.sso.create(
            SupabaseAuthContracts.API.Sso.Request.Create(
                domain: domain,
                providerId: providerId,
                redirectTo: redirectTo,
                skipHttpRedirect: skipHttpRedirect,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                gotrueMetaSecurity: gotrueMetaSecurity
            )
        )
    }
}
