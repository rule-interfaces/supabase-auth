// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "supabase-auth",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Supabase Auth", targets: ["Supabase Auth"]),
        .library(name: "Supabase Auth HTTP Client", targets: ["Supabase Auth HTTP Client"]),
        .library(name: "Supabase Auth Test Support", targets: ["Supabase Auth Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Supabase Auth HTTP Client: the project's origin, the key and the token over http-client"),
        .trait(name: "Generator", description: "Supabase Auth Generator: writes the Generated folders from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/supabase-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Domain", "IETF_RFC_3339", "IETF_RFC_3986", "IETF_RFC_9562", "Macros"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Domain", "IETF_RFC_3339", "IETF_RFC_3986", "IETF_RFC_4648", "IETF_RFC_9562", "Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/domain", branch: "main"),
        .package(url: "https://github.com/rule-codes/email", branch: "main", traits: ["Form", "JSON"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9562", branch: "main"),
    ],
    targets: [
        .target(
            name: "Supabase Auth Types",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Domain", package: "domain"),
                .product(name: "Email", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Domain", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON IETF RFC 9562", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Supabase", package: "supabase-publications"),
            ]
        ),
        .target(
            name: "Supabase Auth",
            dependencies: [
                .target(name: "Supabase Auth Types"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Domain", package: "domain"),
                .product(name: "Email", package: "email"),
                .product(name: "Email Form", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Domain", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form IETF RFC 3986", package: "form"),
                .product(name: "Form IETF RFC 4122", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Domain", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON IETF RFC 9562", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Supabase", package: "supabase-publications"),
            ]
        ),
        .target(
            name: "Supabase Auth HTTP Client",
            dependencies: [
                .target(name: "Supabase Auth"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Supabase Auth Test Support",
            dependencies: [
                .target(name: "Supabase Auth")
            ]
        ),
        .executableTarget(
            name: "Supabase Auth Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Supabase Auth Tests",
            dependencies: [
                .target(name: "Supabase Auth"),
                .target(name: "Supabase Auth HTTP Client"),
                .target(name: "Supabase Auth Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .testTarget(
            name: "Supabase Auth Test Support Tests",
            dependencies: [
                .target(name: "Supabase Auth"),
                .target(name: "Supabase Auth Test Support"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
