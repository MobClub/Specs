Pod::Spec.new do |s|
s.name                = "MOBFoundation"
s.version             = "20261010"
s.summary             = 'mob.com的公共库'
s.license             = 'Copyright © 2012-2018 mob.com'
s.author              = { "mob" => "mobtechsdks@gmail.com" }
s.homepage            = 'http://www.mob.com'
s.source              = { :http => 'https://sdk-dev-ios.oss-cn-hangzhou.aliyuncs.com/files/download/mobfoundation/MOBFoundation_For_iOS_v20261010.zip' }
s.platform            = :ios, '12.0'
s.frameworks          = "JavaScriptCore"
s.libraries           = "z", "c++"
s.vendored_frameworks = 'MOBFoundation/MOBFoundation.xcframework'
s.dependency 'FlyVerifyCSDK','>= 0.0.7'
end
