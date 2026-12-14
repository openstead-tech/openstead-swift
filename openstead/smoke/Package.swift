// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "OpensteadSmoke",
    platforms: [.macOS(.v14)],
    dependencies: [
        .package(url: "https://github.com/supabase/supabase-swift.git", exact: "2.55.8"),
    ],
    targets: [
        .executableTarget(
            name: "OpensteadSmoke",
            dependencies: [.product(name: "Supabase", package: "supabase-swift")]
        ),
    ]
)
