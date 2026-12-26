public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseAuthContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var token: SupabaseAuthContracts.API.Token { get }
            var logout: SupabaseAuthContracts.API.Logout { get }
            var verify: SupabaseAuthContracts.API.Verify { get }
            var authorize: SupabaseAuthContracts.API.Authorize { get }
            var signup: SupabaseAuthContracts.API.Signup { get }
            var recover: SupabaseAuthContracts.API.Recover { get }
            var resend: SupabaseAuthContracts.API.Resend { get }
            var magiclink: SupabaseAuthContracts.API.Magiclink { get }
            var otp: SupabaseAuthContracts.API.Otp { get }
            var user: SupabaseAuthContracts.API.User { get }
            var reauthenticate: SupabaseAuthContracts.API.Reauthenticate { get }
            var factors: SupabaseAuthContracts.API.Factors { get }
            var callback: SupabaseAuthContracts.API.Callback { get }
            var sso: SupabaseAuthContracts.API.Sso { get }
            var invite: SupabaseAuthContracts.API.Invite { get }
            var admin: SupabaseAuthContracts.API.Admin { get }
            var oauth: SupabaseAuthContracts.API.Oauth { get }
            var health: SupabaseAuthContracts.API.Health { get }
            var settings: SupabaseAuthContracts.API.Settings { get }
        }
    }
}

extension SupabaseAuthContracts.API: HTTP.Interface {}
