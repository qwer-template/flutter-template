/// 轮播图数据类型
enum CarouselDataType {
  /// WebView 内部页面
  webview,

  /// 外部浏览器链接
  externalLink,

  /// 应用内导航
  inAppNavigation,

  /// 未知类型
  unknown;

  static CarouselDataType fromString(String? value) {
    switch (value?.toUpperCase()) {
      case 'WEBVIEW':
        return CarouselDataType.webview;
      case 'EXTERNAL_LINK':
        return CarouselDataType.externalLink;
      case 'IN_APP_NAVIGATION':
        return CarouselDataType.inAppNavigation;
      default:
        return CarouselDataType.unknown;
    }
  }

  String toApiString() {
    switch (this) {
      case CarouselDataType.webview:
        return 'WEBVIEW';
      case CarouselDataType.externalLink:
        return 'EXTERNAL_LINK';
      case CarouselDataType.inAppNavigation:
        return 'IN_APP_NAVIGATION';
      case CarouselDataType.unknown:
        return 'UNKNOWN';
    }
  }
}
