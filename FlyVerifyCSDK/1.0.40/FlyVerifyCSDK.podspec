Pod::Spec.new do |s|
s.name                = "FlyVerifyCSDK"
s.version             = "1.0.40"
s.summary             = 'FlyVerify的公共库'
s.license             = 'Copyright © 2012-2024 FlyVerify'
s.author              = { "FlyVerify" => "mobtechsdks@gmail.com" }
s.homepage            = 'http://www.flyverify.com'
s.source              = { :http => 'https://sdk-dev-ios.oss-cn-hangzhou.aliyuncs.com/files/download/flyverifycommon/FlyVerifyCSDK_For_iOS_20261010.zip' }
s.platform            = :ios, '12.0'
s.frameworks          = "JavaScriptCore"
s.libraries           = "z", "c++"
s.vendored_frameworks = 'FlyVerifyCSDK/FlyVerifyCSDK.xcframework'
end
