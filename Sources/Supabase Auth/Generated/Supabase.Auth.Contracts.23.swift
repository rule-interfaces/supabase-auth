public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseAuthContracts.API.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Saml: Saml.Interface, Sendable {
        public protocol Interface {
            var metadata: SupabaseAuthContracts.API.Sso.Saml.Metadata { get }
            var acs: SupabaseAuthContracts.API.Sso.Saml.Acs { get }
        }
    }
}

extension SupabaseAuthContracts.API.Sso.Saml: HTTP.Interface {}
