// swift-tools-version: 5.9
// PUBLIC distribution manifest — this file plus the compiled Verifeye.xcframework is everything the
// CI pushes to the code-free public repo. No source from the monorepo ever lands here.
//
// Self-contained model: the XCFramework is built with its AWS/Amplify/FaceLiveness dependencies
// statically embedded and hidden from the public .swiftinterface (the SDK imports them with
// `@_implementationOnly`). Consumers therefore add NOTHING beyond this package — no AWS/Amplify
// packages, no duplicate symbols — and simply `import Verifeye`.
import PackageDescription

let package = Package(
    name: "Verifeye",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "Verifeye", targets: ["Verifeye"])
    ],
    targets: [
        // The compiled, self-contained SDK. Module name = `Verifeye`. Built by CI from the private
        // monorepo (verify-sdk-ios/distribution/xcframework), never from source shipped here.
        .binaryTarget(name: "Verifeye", path: "Verifeye.xcframework")
    ]
)
