#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Supabase_Auth
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("SupabaseAuthContracts.API.Token.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Token.Create.route) }
            Self.record("SupabaseAuthContracts.API.Logout.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Logout.Create.route) }
            Self.record("SupabaseAuthContracts.API.Verify.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Verify.Get.route) }
            Self.record("SupabaseAuthContracts.API.Verify.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Verify.Create.route) }
            Self.record("SupabaseAuthContracts.API.Authorize.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Authorize.Get.route) }
            Self.record("SupabaseAuthContracts.API.Signup.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Signup.Create.route) }
            Self.record("SupabaseAuthContracts.API.Recover.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Recover.Create.route) }
            Self.record("SupabaseAuthContracts.API.Resend.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Resend.Create.route) }
            Self.record("SupabaseAuthContracts.API.Magiclink.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Magiclink.Create.route) }
            Self.record("SupabaseAuthContracts.API.Otp.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Otp.Create.route) }
            Self.record("SupabaseAuthContracts.API.User.Identities.Authorize.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.User.Identities.Authorize.Get.route) }
            Self.record("SupabaseAuthContracts.API.User.Identities.Delete.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.User.Identities.Delete.route) }
            Self.record("SupabaseAuthContracts.API.User.Oauth.Grants.List.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.User.Oauth.Grants.List.route) }
            Self.record("SupabaseAuthContracts.API.User.Oauth.Grants.Delete.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.User.Oauth.Grants.Delete.route) }
            Self.record("SupabaseAuthContracts.API.User.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.User.Get.route) }
            Self.record("SupabaseAuthContracts.API.User.Update.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.User.Update.route) }
            Self.record("SupabaseAuthContracts.API.Reauthenticate.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Reauthenticate.Get.route) }
            Self.record("SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify.Create.route) }
            Self.record("SupabaseAuthContracts.API.Factors.RecoveryCodes.Regenerate.Create.route", expected: 2) {
                Benchmark.consume(SupabaseAuthContracts.API.Factors.RecoveryCodes.Regenerate.Create.route)
            }
            Self.record("SupabaseAuthContracts.API.Factors.RecoveryCodes.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Factors.RecoveryCodes.Get.route) }
            Self.record("SupabaseAuthContracts.API.Factors.RecoveryCodes.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Factors.RecoveryCodes.Create.route) }
            Self.record("SupabaseAuthContracts.API.Factors.RecoveryCodes.Delete.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Factors.RecoveryCodes.Delete.route) }
            Self.record("SupabaseAuthContracts.API.Factors.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Factors.Create.route) }
            Self.record("SupabaseAuthContracts.API.Factors.Challenge.route", expected: 3) { Benchmark.consume(SupabaseAuthContracts.API.Factors.Challenge.route) }
            Self.record("SupabaseAuthContracts.API.Factors.Verify.route", expected: 3) { Benchmark.consume(SupabaseAuthContracts.API.Factors.Verify.route) }
            Self.record("SupabaseAuthContracts.API.Factors.Delete.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Factors.Delete.route) }
            Self.record("SupabaseAuthContracts.API.Callback.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Callback.Get.route) }
            Self.record("SupabaseAuthContracts.API.Callback.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Callback.Create.route) }
            Self.record("SupabaseAuthContracts.API.Sso.Saml.Metadata.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Sso.Saml.Metadata.Get.route) }
            Self.record("SupabaseAuthContracts.API.Sso.Saml.Acs.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Sso.Saml.Acs.Create.route) }
            Self.record("SupabaseAuthContracts.API.Sso.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Sso.Create.route) }
            Self.record("SupabaseAuthContracts.API.Invite.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Invite.Create.route) }
            Self.record("SupabaseAuthContracts.API.Admin.GenerateLink.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.GenerateLink.Create.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Audit.List.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Audit.List.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Users.Factors.List.route", expected: 3) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Users.Factors.List.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Users.Factors.Update.route", expected: 3) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Users.Factors.Update.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Users.Factors.Delete.route", expected: 3) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Users.Factors.Delete.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Users.List.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Users.List.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Users.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Users.Get.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Users.Update.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Users.Update.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Users.Delete.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Users.Delete.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Sso.Providers.List.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Sso.Providers.List.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Sso.Providers.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Sso.Providers.Create.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Sso.Providers.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Sso.Providers.Get.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Sso.Providers.Update.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Sso.Providers.Update.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Sso.Providers.Delete.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Sso.Providers.Delete.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Oauth.Clients.List.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Oauth.Clients.List.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Oauth.Clients.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Oauth.Clients.Create.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Oauth.Clients.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Oauth.Clients.Get.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Oauth.Clients.Update.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Oauth.Clients.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("SupabaseAuthContracts.API.Admin.Oauth.Clients.Delete.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.Oauth.Clients.Delete.route) }
            Self.record("SupabaseAuthContracts.API.Admin.Oauth.Clients.RegenerateSecret.route", expected: 3) {
                Benchmark.consume(SupabaseAuthContracts.API.Admin.Oauth.Clients.RegenerateSecret.route)
            }
            Self.record("SupabaseAuthContracts.API.Admin.CustomProviders.List.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.CustomProviders.List.route) }
            Self.record("SupabaseAuthContracts.API.Admin.CustomProviders.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.CustomProviders.Create.route) }
            Self.record("SupabaseAuthContracts.API.Admin.CustomProviders.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.CustomProviders.Get.route) }
            Self.record("SupabaseAuthContracts.API.Admin.CustomProviders.Update.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.CustomProviders.Update.route) }
            Self.record("SupabaseAuthContracts.API.Admin.CustomProviders.Delete.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Admin.CustomProviders.Delete.route) }
            Self.record("SupabaseAuthContracts.API.Oauth.Clients.Register.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Oauth.Clients.Register.Create.route) }
            Self.record("SupabaseAuthContracts.API.Oauth.Token.Create.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Oauth.Token.Create.route) }
            Self.record("SupabaseAuthContracts.API.Oauth.Authorize.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Oauth.Authorize.Get.route) }
            Self.record("SupabaseAuthContracts.API.Oauth.Authorizations.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Oauth.Authorizations.Get.route) }
            Self.record("SupabaseAuthContracts.API.Oauth.Authorizations.Consent.route", expected: 3) { Benchmark.consume(SupabaseAuthContracts.API.Oauth.Authorizations.Consent.route) }
            Self.record("SupabaseAuthContracts.API.Health.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Health.Get.route) }
            Self.record("SupabaseAuthContracts.API.Settings.Get.route", expected: 2) { Benchmark.consume(SupabaseAuthContracts.API.Settings.Get.route) }
        }
    }
#endif
