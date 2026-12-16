Pod::Spec.new do |s|
  s.name = 'ExponentialClient'
  s.ios.deployment_target = '12.0'
  s.osx.deployment_target = '10.13'
  s.tvos.deployment_target = '12.0'
  s.watchos.deployment_target = '4.0'
  s.version = '0.0.1'
  s.source = { :git => "https://github.com/se7enxweb/exponentialcms-client-swift.git", :tag => "v0.0.1" }
  s.authors = 'Exponential Foundation and 7x'
  s.license = MIT OR LGPL-2.1-or-later OR GPL-2.0-or-later
  s.homepage = 'https://github.com/se7enxweb/exponentialcms-client-swift'
  s.summary = 'The Exponential CMS content REST API client, generated from the kernel contract (OpenAPI 3.1).'
  s.source_files = 'Sources/ExponentialClient/**/*.swift'
end
