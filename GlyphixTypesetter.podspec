Pod::Spec.new do |spec|
  spec.name = 'GlyphixTypesetter'
  spec.version = '2.3.7'
  spec.homepage = 'https://github.com/videni/GlyphixTextFx'
  spec.license = { :type => 'MIT', :file => 'LICENSE' }
  spec.author = 'ktiays'
  spec.source = { :git => 'https://github.com/videni/GlyphixTextFx.git', :branch => 'matetext' }
  spec.ios.deployment_target = '13.0'
  spec.summary = 'Text layout and glyph placement for GlyphixTextFx.'
  spec.source_files = 'Sources/GlyphixTypesetter/**/*.swift'
  spec.swift_version = '5.0'
  spec.dependency 'GlyphixWith', '= 2.1.5'
end
