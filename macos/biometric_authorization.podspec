Pod::Spec.new do |s|
  s.name        = 'biometric_authorization'
  s.version     = '1.3.0'
  s.summary     = 'Biometric authentication for Flutter on macOS.'
  s.homepage    = 'https://github.com/maojiu-bb/biometric_authorization'
  s.license     = { :type => 'MIT', :file => '../LICENSE' }
  s.author      = 'maojiu-bb'
  s.source      = { :path => '.' }
  s.source_files = 'biometric_authorization/Sources/biometric_authorization/**/*.swift'
  s.resource_bundles = {
    'biometric_authorization_privacy' => [
      'biometric_authorization/Sources/biometric_authorization/PrivacyInfo.xcprivacy'
    ]
  }

  s.dependency 'FlutterMacOS'
  s.platform = :osx, '10.15'
  s.swift_version = '5.0'
  s.frameworks = 'LocalAuthentication', 'SwiftUI'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
end
