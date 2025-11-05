/// 依赖注入使用示例
///
/// 这个文件展示了如何在项目中使用依赖注入

import 'package:flutter/material.dart';
import 'injection.dart';
import '../domain/usecase/agreement/GetAgreementUseCase.dart';
import '../domain/usecase/carousel/GetCarouselListUseCase.dart';
import '../domain/usecase/feedback/CreateFeedbackUseCase.dart';

/// 示例 1: 在普通 Dart 类中使用
class ExampleService {
  void exampleMethod() async {
    // 直接通过 getIt 获取实例
    final getAgreementUseCase = getIt<GetAgreementUseCase>();

    try {
      final agreement = await getAgreementUseCase.call('privacy_policy');
      print('协议标题: ${agreement.title}');
    } catch (e) {
      print('获取协议失败: $e');
    }
  }
}

/// 示例 2: 在 StatelessWidget 中使用
class ExampleAgreementWidget extends StatelessWidget {
  const ExampleAgreementWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 在 build 方法中获取
    final getAgreementUseCase = getIt<GetAgreementUseCase>();

    return FutureBuilder(
      future: getAgreementUseCase.call('privacy_policy'),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return Text('错误: ${snapshot.error}');
        }

        final agreement = snapshot.data;
        return Text(agreement?.title ?? '');
      },
    );
  }
}

/// 示例 3: 在 StatefulWidget 中使用
class ExampleCarouselWidget extends StatefulWidget {
  const ExampleCarouselWidget({Key? key}) : super(key: key);

  @override
  State<ExampleCarouselWidget> createState() => _ExampleCarouselWidgetState();
}

class _ExampleCarouselWidgetState extends State<ExampleCarouselWidget> {
  // 将 UseCase 作为类成员变量
  late final GetCarouselListUseCase _getCarouselListUseCase;

  @override
  void initState() {
    super.initState();
    // 在 initState 中获取
    _getCarouselListUseCase = getIt<GetCarouselListUseCase>();
    _loadCarousels();
  }

  Future<void> _loadCarousels() async {
    try {
      final carousels = await _getCarouselListUseCase.call('home');
      print('获取到 ${carousels.length} 个轮播图');
    } catch (e) {
      print('获取轮播图失败: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

/// 示例 4: 在事件处理中使用
class ExampleFeedbackWidget extends StatelessWidget {
  const ExampleFeedbackWidget({Key? key}) : super(key: key);

  Future<void> _submitFeedback(String content) async {
    // 在方法中获取
    final createFeedbackUseCase = getIt<CreateFeedbackUseCase>();

    try {
      await createFeedbackUseCase.call(content);
      print('反馈提交成功');
    } catch (e) {
      print('反馈提交失败: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => _submitFeedback('这是一个测试反馈'),
      child: Text('提交反馈'),
    );
  }
}

/// 示例 5: 在自定义类的构造函数中注入
class MyViewModel {
  final GetAgreementUseCase _getAgreementUseCase;
  final GetCarouselListUseCase _getCarouselListUseCase;

  // 可以手动注入，也可以使用 @injectable 注解让它自动注入
  MyViewModel({
    GetAgreementUseCase? getAgreementUseCase,
    GetCarouselListUseCase? getCarouselListUseCase,
  })  : _getAgreementUseCase = getAgreementUseCase ?? getIt<GetAgreementUseCase>(),
        _getCarouselListUseCase = getCarouselListUseCase ?? getIt<GetCarouselListUseCase>();

  Future<void> loadData() async {
    final agreement = await _getAgreementUseCase.call('privacy_policy');
    final carousels = await _getCarouselListUseCase.call('home');
    print('加载了协议: ${agreement.title}');
    print('加载了 ${carousels.length} 个轮播图');
  }
}

/// 如何使用这些示例：
///
/// 1. 确保在 main() 中已调用 configureDependencies()
/// 2. 然后在任何地方使用 getIt<YourClass>() 获取实例
/// 3. 所有依赖都会自动注入，不需要手动创建
