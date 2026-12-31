public import Coder
public import Email
public import IETF_RFC_3986
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct User: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var user: Supabase.Auth.Path.User { .init(contract: contract) }
}

extension Supabase.Auth.Path.User {
    public func get() async throws(Supabase.Auth.Failure) -> Supabase.Auth.User { try await self.contract.user.get() }

    public func update(
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        phone: String? = nil,
        password: String? = nil,
        currentPassword: String? = nil,
        nonce: String? = nil,
        data: JSON? = nil,
        appMetadata: JSON? = nil,
        channel: SupabaseAuthContracts.API.User.Request.Update.Channel? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.User.Request.Update.CodeChallengeMethod? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.User {
        try await self.contract.user.update(
            SupabaseAuthContracts.API.User.Request.UpdateQuery(redirectTo: redirectTo),
            SupabaseAuthContracts.API.User.Request.Update(
                email: email,
                phone: phone,
                password: password,
                currentPassword: currentPassword,
                nonce: nonce,
                data: data,
                appMetadata: appMetadata,
                channel: channel,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod
            )
        )
    }
}
