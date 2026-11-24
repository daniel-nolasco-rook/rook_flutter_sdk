# Generator versions used for the checked-in output. Different versions
# produce different code and may need different runtime dependencies.
#   protoc_plugin    25.0.0  (dart pub global activate protoc_plugin 25.0.0)
#   protoc-gen-swift 1.40.0  (matches the swift-protobuf lower bound in Package.swift)

# Dart
protoc --dart_out=../lib/src/data/proto protos.proto

# Swift
protoc --swift_out=../ios/rook_sdk_apple_health/Sources/rook_sdk_apple_health/Proto protos.proto
