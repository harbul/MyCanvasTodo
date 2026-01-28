// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CanvasTodo",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .executable(name: "CanvasTodo", targets: ["CanvasTodo"])
    ],
    targets: [
        .executableTarget(
            name: "CanvasTodo",
            path: "Sources/CanvasTodo"
        ),
        .testTarget(
            name: "CanvasTodoTests",
            dependencies: ["CanvasTodo"],
            path: "Tests/CanvasTodoTests"
        )
    ]
)

