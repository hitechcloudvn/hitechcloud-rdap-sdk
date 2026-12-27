// swift-tools-version:5.9
// Swift Package for the HiTechCloud RDAP SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudRdap",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudRdap", targets: ["HiTechCloudRdap"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudRdap",
            path: "swift/Sources/HiTechCloudRdap"
        ),
        .testTarget(
            name: "HiTechCloudRdapTests",
            dependencies: ["HiTechCloudRdap"],
            path: "swift/Tests/HiTechCloudRdapTests"
        ),
        .executableTarget(
            name: "HiTechCloudRdapExample",
            dependencies: ["HiTechCloudRdap"],
            path: "swift/Examples/Basic"
        ),
    ]
)
