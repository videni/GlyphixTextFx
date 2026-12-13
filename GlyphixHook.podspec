Pod::Spec.new do |spec|
  spec.name = 'GlyphixHook'
  spec.version = '2.3.7'
  spec.homepage = 'https://github.com/videni/GlyphixTextFx'
  spec.license = { :type => 'MIT', :file => 'LICENSE' }
  spec.author = 'ktiays'
  spec.source = { :git => 'https://github.com/videni/GlyphixTextFx.git', :branch => 'matetext' }
  spec.ios.deployment_target = '13.0'
  spec.summary = 'Objective-C runtime support for GlyphixTextFx.'
  spec.source_files = 'Sources/GlyphixHook/**/*.{h,mm}'
  spec.public_header_files = 'Sources/GlyphixHook/include/*.h'
  spec.header_mappings_dir = 'Sources/GlyphixHook/include'
end
