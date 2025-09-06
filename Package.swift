// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "MeetMeDating",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .executable(
            name: "MeetMeDating",
            targets: ["MeetMeDating"]
        ),
    ],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "MeetMeDating",
            dependencies: []
        ),
    ]
)