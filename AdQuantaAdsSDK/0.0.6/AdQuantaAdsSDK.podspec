Pod::Spec.new do |s|
  tradplus_adapters = %w[
    AdMobAdapter
    VungleAdapter
    InMobiAdapter
    MintegralAdapter
    PangleAdapter
    TPCrossAdapter
    YandexAdapter
    TPZMaticooAdapter
    TaurusXAdapter
    MolocoAdapter
    MagniteAdapter
  ]

  s.name             = 'AdQuantaAdsSDK'
  s.version          = '0.0.6'
  s.summary          = 'AdQuanta iOS advertising mediation SDK.'
  s.description      = <<-DESC
    AdQuantaAdsSDK provides slot-based routing for AdMob and TradPlus ad formats.
  DESC
  s.homepage         = 'https://github.com/Ad-Quanta/adquanta-ios-sdk-releases'
  s.license          = { :type => 'Proprietary', :file => 'LICENSE' }
  s.author           = { 'AdQuanta' => 'support@adquanta.com' }
  s.source           = {
    :http   => 'https://github.com/Ad-Quanta/adquanta-ios-sdk-releases/releases/download/0.0.6/AdQuantaAdsSDK-0.0.6-Core-XCFramework.zip',
    :sha256 => '5ef325590b8f77f321043e1c2b63930d4ea307a4d810a278e07b8edf753e3598'
  }

  s.platform         = :ios, '13.0'
  s.requires_arc     = true
  # TradPlus and several downstream adapters ship static XCFrameworks.
  s.static_framework = true
  s.module_name      = 'AdQuantaAdsSDK'
  s.swift_version    = '5.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.default_subspecs = 'Core'

  s.subspec 'Core' do |core|
    core.vendored_frameworks = 'adquanta_ads_sdk.xcframework'
    core.frameworks = 'Foundation', 'UIKit'
    core.libraries  = 'sqlite3'
    core.dependency 'TradPlusAdSDK', '15.12.1'
    tradplus_adapters.each do |adapter|
      core.dependency "TradPlusAdSDK/#{adapter}", '15.12.1'
    end
    core.dependency 'Google-Mobile-Ads-SDK', '13.6.0'
    core.dependency 'PostHog', '~> 3.3'
    core.dependency 'VungleAds'
    core.dependency 'InMobiSDK'
    core.dependency 'MintegralAdSDK/All'
    core.dependency 'Ads-Global'
    core.dependency 'YandexMobileAds', '8.2.1'
    core.dependency 'zMaticoo'
    core.dependency 'TaurusxAdsSDK'
    core.dependency 'MolocoSDKiOS'
    core.dependency 'MagniteSDK'
  end
end
