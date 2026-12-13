Pod::Spec.new do |spec|
  spec.name = 'GlyphixTextFx'
  spec.version = '2.3.7'
  spec.homepage = 'https://github.com/videni/GlyphixTextFx'
  spec.license = { :type => 'MIT', :file => 'LICENSE' }
  spec.author = 'ktiays'
  spec.source = { :git => 'https://github.com/videni/GlyphixTextFx.git', :branch => 'matetext' }
  spec.ios.deployment_target = '13.0'
  spec.summary = 'Animated text rendering and glyph transitions.'
  spec.source_files = 'Sources/GlyphixTextFx/**/*.swift'
  spec.swift_version = '5.0'
  spec.dependency 'GlyphixHook', '= 2.3.7'
  spec.dependency 'GlyphixTypesetter', '= 2.3.7'
  spec.dependency 'Respring', '= 1.2.0'
  spec.dependency 'Choreographer', '= 0.2.0'
  spec.dependency 'GlyphixWith', '= 2.1.5'
end
