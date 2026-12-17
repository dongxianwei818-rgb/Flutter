import 'package:json_annotation/json_annotation.dart';
import 'address.dart';

/// 这允许 `User` 类访问生成文件中私有成员。此值是 *.g.dart，其中星号表示源文件名。
part 'user.g.dart';

/// 用于代码生成器知道需要为该类生成 JSON 序列化逻辑的注释。
@JsonSerializable(explicitToJson: true)
class User {
  User(this.name, this.email, this.address);

  String name;
  String email;
  Address address;

  /// 用于根据映射创建新的 User 实例的必需工厂构造函数。将映射传递给生成的 `_$UserFromJson()` 构造函数。
  /// 构造函数以源类命名，在本例中为 User。
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// `toJson` 是类声明支持序列化到 JSON 的约定。实现只是调用私有的、生成的帮助程序方法 `_$UserToJson`。
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
