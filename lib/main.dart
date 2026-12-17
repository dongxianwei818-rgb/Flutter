import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widget_previews.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:http/http.dart' as http;
import 'package:transparent_image/transparent_image.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

// ✅ 顶层公开函数（不能带下划线 _ 私有），返回Widget，加上@Preview注解
@Preview(group: "123", name: "456")
Widget testCard() {
  return MyCustomForm();
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('en'), // 英语
        Locale('es'), // 西班牙语
      ],
      locale: const Locale("es"),
      home: DefaultTabController(length: 5, child: ExampleDragAndDrop()),
      debugShowCheckedModeBanner: false,
      builder: BotToastInit(),
      navigatorObservers: [BotToastNavigatorObserver()],
    );
  }
}

const List<Item> _items = [
  Item(
    name: '菠菜披萨',
    totalPriceCents: 1299,
    uid: '1',
    imageProvider: NetworkImage(
      'https://docs.flutter.dev'
      '/cookbook/img-files/effects/split-check/Food1.jpg',
    ),
  ),
  Item(
    name: '蔬菜盛宴',
    totalPriceCents: 799,
    uid: '2',
    imageProvider: NetworkImage(
      'https://docs.flutter.dev'
      '/cookbook/img-files/effects/split-check/Food2.jpg',
    ),
  ),
  Item(
    name: '鸡肉帕尔马干酪',
    totalPriceCents: 1499,
    uid: '3',
    imageProvider: NetworkImage(
      'https://docs.flutter.dev'
      '/cookbook/img-files/effects/split-check/Food3.jpg',
    ),
  ),
];

class Todo {
  final String title;
  final String description;

  const Todo(this.title, this.description);
}

@immutable
class ExampleDragAndDrop extends StatefulWidget {
  const ExampleDragAndDrop({super.key});

  @override
  State<ExampleDragAndDrop> createState() => _ExampleDragAndDropState();
}

class _ExampleDragAndDropState extends State<ExampleDragAndDrop>
    with TickerProviderStateMixin {
  final List<Customer> _people = [
    Customer(
      name: 'Makayla',
      imageProvider: const NetworkImage(
        'https://docs.flutter.dev'
        '/cookbook/img-files/effects/split-check/Avatar1.jpg',
      ),
    ),
    Customer(
      name: 'Nathan',
      imageProvider: const NetworkImage(
        'https://docs.flutter.dev'
        '/cookbook/img-files/effects/split-check/Avatar2.jpg',
      ),
    ),
    Customer(
      name: 'Emilio',
      imageProvider: const NetworkImage(
        'https://docs.flutter.dev'
        '/cookbook/img-files/effects/split-check/Avatar3.jpg',
      ),
    ),
  ];
  final dismissedItems = List<String>.generate(20, (i) => 'Item ${i + 1}');

  final GlobalKey _draggableKey = GlobalKey();
  final _customFormKey = GlobalKey<_MyCustomFormState>();
  final _playerFormKey = GlobalKey<_VideoPlayerScreenState>();

  void _itemDroppedOnCustomerCart({
    required Item item,
    required Customer customer,
  }) {
    setState(() {
      customer.items.add(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Color(0xFFF64209)),
        title: Text(AppLocalizations.of(context)!.helloWorld),
        bottom: const TabBar(
          tabs: [
            Tab(icon: Icon(Icons.route)),
            Tab(icon: Icon(Icons.directions_car)),
            Tab(icon: Icon(Icons.directions_transit)),
            Tab(icon: Icon(Icons.directions_bike)),
            Tab(icon: Icon(Icons.text_fields)),
          ],
        ),
        backgroundColor: const Color(0xFFF7F7F7),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                spacing: 1,
                children: [
                  Text('123'),
                  SizedBox(width: 10),
                  ElevatedButton(onPressed: () => {}, child: Text('data')),
                ],
              ),
            ),
          ),
        ],
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      body: TabBarView(
        children: [
          FirstRoute(),
          HttpPage(),
          ParseInServer(),
          Icon(Icons.directions_bike),
          SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              children: [_buildContent()],
            ),
          ),
        ],
      ),
      drawer: Builder(
        builder: (context) {
          return Drawer(
            // 向抽屉添加 ListView。这确保用户在垂直空间不足以容纳所有内容时，可以滚动浏览抽屉中的选项。
            child: ListView(
              // 重要：从 ListView 中移除任何填充。
              padding: EdgeInsets.zero,
              children: [
                const DrawerHeader(
                  decoration: BoxDecoration(color: Colors.blue),
                  child: Text('Drawer Header'),
                ),
                ListTile(
                  title: const Text('Item 1'),
                  onTap: () {
                    // 更新应用的状态。
                    // ...
                  },
                ),
                ListTile(
                  title: const Text('Item 2'),
                  onTap: () {
                    // 更新应用的状态。
                    // ...
                  },
                ),
                Builder(
                  builder: (context) {
                    return ListTile(
                      title: const Text('Close Drawer'),
                      onTap: () {
                        Scaffold.of(context).closeDrawer();
                      },
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 10,
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            onPressed: () => _customFormKey.currentState?.onSubmit(),
            tooltip: 'Show me the value!',
            child: const Icon(Icons.text_fields),
          ),
          FloatingActionButton(
            onPressed: () {
              // 将播放或暂停包装在对 `setState` 的调用中。这确保
              // 显示正确的图标。
              setState(() {
                // 如果视频正在播放，则暂停它。
                if (_playerFormKey.currentState?._controller.value.isPlaying ??
                    false) {
                  _playerFormKey.currentState?._controller.pause();
                } else {
                  // 如果视频已暂停，则播放它。
                  _playerFormKey.currentState?._controller.play();
                }
              });
            },
            // 根据播放器的状态显示正确的图标。
            child: Icon(
              _playerFormKey.currentState?._controller.value.isPlaying ?? false
                  ? Icons.pause
                  : Icons.play_arrow,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return SafeArea(
      child: Column(
        // mainAxisSize: MainAxisSize.min,
        children: [
          FadeInImageItem(),
          _buildMenuList(),
          SizedBox(height: 300, child: _buildDismissedItems()),
          _buildPeopleRow(),
          MyCustomForm(key: _customFormKey),
          CallbackShortCutItem(),
          // ShortCutsItem()
          VideoPlayerScreen(key: _playerFormKey),
        ],
      ),
    );
  }

  Widget _buildMenuList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: _items.length,
      separatorBuilder: (context, index) {
        return const SizedBox(height: 12);
      },
      itemBuilder: (context, index) {
        final item = _items[index];
        return _buildMenuItem(item: item);
      },
    );
  }

  Widget _buildMenuItem({required Item item}) {
    return LongPressDraggable<Item>(
      data: item,
      dragAnchorStrategy: pointerDragAnchorStrategy,
      feedback: DraggingListItem(
        dragKey: _draggableKey,
        photoProvider: item.imageProvider,
      ),
      child: MenuListItem(
        name: item.name,
        price: item.formattedTotalItemPrice,
        photoProvider: item.imageProvider,
      ),
    );
  }

  Widget _buildPeopleRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
      child: Row(children: _people.map(_buildPersonWithDropZone).toList()),
    );
  }

  Widget _buildDismissedItems() {
    return ListView.builder(
      primary: false,
      itemCount: dismissedItems.length,
      itemBuilder: (context, index) {
        final item = dismissedItems[index];
        return _SwipeDeleteTile(
          key: Key(item),
          item: item,
          onDelete: () {
            setState(() {
              dismissedItems.removeAt(index);
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$item dismissed'),
                action: SnackBarAction(
                  label: 'Undo',
                  onPressed: () {
                    setState(() {
                      dismissedItems.insert(index, item);
                    });
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPersonWithDropZone(Customer customer) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: DragTarget<Item>(
          builder: (context, candidateItems, rejectedItems) {
            return CustomerCart(
              hasItems: customer.items.isNotEmpty,
              highlighted: candidateItems.isNotEmpty,
              customer: customer,
            );
          },
          onAcceptWithDetails: (details) {
            _itemDroppedOnCustomerCart(item: details.data, customer: customer);
          },
        ),
      ),
    );
  }
}

class _SwipeDeleteTile extends StatefulWidget {
  const _SwipeDeleteTile({
    super.key,
    required this.item,
    required this.onDelete,
  });

  final String item;
  final VoidCallback onDelete;

  @override
  State<_SwipeDeleteTile> createState() => _SwipeDeleteTileState();
}

class _SwipeDeleteTileState extends State<_SwipeDeleteTile> {
  static const _actionWidth = 88.0;
  double _offset = 0;

  void _onDragUpdate(DragUpdateDetails details) {
    setState(() {
      _offset = (_offset + details.delta.dx).clamp(-_actionWidth, 0);
    });
  }

  void _onDragEnd(DragEndDetails details) {
    setState(() {
      _offset = _offset < -_actionWidth / 2 ? -_actionWidth : 0;
    });
  }

  /*
  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: widget.onDelete,
                child: const SizedBox(
                  width: _actionWidth,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.delete, color: Colors.white),
                      SizedBox(height: 4),
                      Text('删除', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Transform.translate(
            offset: Offset(_offset, 0),
            child: GestureDetector(
              onHorizontalDragUpdate: _onDragUpdate,
              onHorizontalDragEnd: _onDragEnd,
              onTap: () {
                if (_offset != 0) {
                  setState(() => _offset = 0);
                }
              },
              child: ColoredBox(
                color: Theme.of(context).colorScheme.surface,
                child: ListTile(
                  title: Text(widget.item),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }*/
  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ColoredBox(
              color: Theme.of(context).colorScheme.surface,
              child: ListTile(title: Text(widget.item)),
            ),
          ),
          InkWell(
            onTap: widget.onDelete,
            child: const ColoredBox(
              color: Colors.red,
              child: SizedBox(
                width: _actionWidth,
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.delete, color: Colors.white),
                      SizedBox(width: 4),
                      Text('删除', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomerCart extends StatelessWidget {
  const CustomerCart({
    super.key,
    required this.customer,
    this.highlighted = false,
    this.hasItems = false,
  });

  final Customer customer;
  final bool highlighted;
  final bool hasItems;

  @override
  Widget build(BuildContext context) {
    final textColor = highlighted ? Colors.white : Colors.black;

    return Transform.scale(
      scale: highlighted ? 1.2 : 1.0,
      child: Material(
        elevation: highlighted ? 8 : 4,
        borderRadius: BorderRadius.circular(22),
        color: highlighted ? const Color(0xFFF64209) : Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: SizedBox(
                  width: 46,
                  height: 46,
                  child: Image(
                    image: customer.imageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                customer.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: textColor,
                  fontWeight: hasItems ? FontWeight.normal : FontWeight.bold,
                ),
              ),
              Visibility(
                visible: hasItems,
                maintainState: true,
                maintainAnimation: true,
                maintainSize: true,
                child: Column(
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      customer.formattedTotalItemPrice,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: textColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${customer.items.length} item${customer.items.length != 1 ? 's' : ''}',
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: textColor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Material(
                type: MaterialType.transparency, // 透明，不画底色
                child: InkWell(
                  onTap: () {
                    BotToast.showText(text: "操作成功！");
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('操作成功22！')));
                  },
                  child: Text("透明背景有水波纹"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuListItem extends StatelessWidget {
  const MenuListItem({
    super.key,
    this.name = '',
    this.price = '',
    required this.photoProvider,
    this.isDepressed = false,
  });

  final String name;
  final String price;
  final ImageProvider photoProvider;
  final bool isDepressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 12,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 120,
                height: 120,
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 100),
                    curve: Curves.easeInOut,
                    height: isDepressed ? 115 : 120,
                    width: isDepressed ? 115 : 120,
                    child: Image(image: photoProvider, fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 30),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    price,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DraggingListItem extends StatelessWidget {
  const DraggingListItem({
    super.key,
    required this.dragKey,
    required this.photoProvider,
  });

  final GlobalKey dragKey;
  final ImageProvider photoProvider;

  @override
  Widget build(BuildContext context) {
    return FractionalTranslation(
      translation: const Offset(-0.5, -0.5),
      child: ClipRRect(
        key: dragKey,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: 150,
          width: 150,
          child: Opacity(
            opacity: 0.85,
            child: Image(image: photoProvider, fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}

@immutable
class Item {
  const Item({
    required this.totalPriceCents,
    required this.name,
    required this.uid,
    required this.imageProvider,
  });
  final int totalPriceCents;
  final String name;
  final String uid;
  final ImageProvider imageProvider;
  String get formattedTotalItemPrice =>
      '\$${(totalPriceCents / 100.0).toStringAsFixed(2)}';
}

class Customer {
  Customer({required this.name, required this.imageProvider, List<Item>? items})
    : items = items ?? [];

  final String name;
  final ImageProvider imageProvider;
  final List<Item> items;

  String get formattedTotalItemPrice {
    final totalPriceCents = items.fold<int>(
      0,
      (prev, item) => prev + item.totalPriceCents,
    );
    return '\$${(totalPriceCents / 100.0).toStringAsFixed(2)}';
  }
}

class MyCustomForm extends StatefulWidget {
  MyCustomForm({super.key});

  @override
  State<MyCustomForm> createState() => _MyCustomFormState();
}

class _MyCustomFormState extends State<MyCustomForm> {
  // 创建一个文本控制器并使用它来检索 TextField 的当前值。
  final myController = TextEditingController();
  final myController2 = TextEditingController();
  final myController3 = TextEditingController();
  final myController4 = TextEditingController();
  late FocusNode myFocusNode;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    // 开始监听更改。
    myController.addListener(_printLatestValue);
    myFocusNode = FocusNode();
  }

  @override
  void dispose() {
    // 当小部件从小部件树中移除时清理控制器。
    myController.dispose();
    // 处置表单时清理焦点节点。
    myFocusNode.dispose();
    super.dispose();
  }

  void _printLatestValue() {
    final text = myController.text;
    print('第二个文本字段: $text (${text.characters.length})');
  }

  void onSubmit() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('324'),
          content: Text(myController.text),
        );
      },
    );

    myController2.clear();
    myFocusNode.requestFocus();

    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('正在处理数据')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('表单验证失败')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: TextField(
            controller: myController,
            autofocus: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Enter a search term',
            ),
            onChanged: (text) {
              print(text);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: TextFormField(
            controller: myController2,
            focusNode: myFocusNode,
            decoration: const InputDecoration(
              border: UnderlineInputBorder(),
              labelText: 'Enter your username',
            ),
          ),
        ),
        Text('Form 表单验证'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: myController3,
                  decoration: const InputDecoration(
                    border: UnderlineInputBorder(),
                    labelText: 'Enter your username',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '请输入username';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: myController4,
                  decoration: const InputDecoration(
                    border: UnderlineInputBorder(),
                    labelText: 'Enter your password',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '请输入password';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class CallbackShortCutItem extends StatefulWidget {
  const CallbackShortCutItem({super.key});

  @override
  State<CallbackShortCutItem> createState() => _CallbackShortCutItemState();
}

class _CallbackShortCutItemState extends State<CallbackShortCutItem> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.arrowUp): () {
          setState(() => count = count + 1);
        },
        const SingleActivator(LogicalKeyboardKey.arrowDown): () {
          setState(() => count = count - 1);
        },
      },
      child: Focus(
        autofocus: true,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text('按向上箭头键可添加到计数器'),
              const Text('按向下箭头键可从计数器中减去'),
              TextField(
                controller: TextEditingController(text: count.toString()),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: '计数器',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FadeInImageItem extends StatefulWidget {
  const FadeInImageItem({super.key});

  @override
  State<FadeInImageItem> createState() => _FadeInImageItemState();
}

class _FadeInImageItemState extends State<FadeInImageItem> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        const Center(child: CircularProgressIndicator()),
        Column(
          children: [
            Center(
              child: FadeInImage.memoryNetwork(
                placeholder: kTransparentImage,
                image: 'https://picsum.photos/250?image=9',
              ),
            ),
            Center(
              child: FadeInImage(
                placeholder: MemoryImage(kTransparentImage),
                image: const AssetImage('assets/images/work_order_bg.png'),
                width: 150,
                height: 150,
              ),
            ),
            FadeInImage.assetNetwork(
              placeholder: 'assets/images/work_order_bg.png',
              image: 'assets/images/work_order_bg.png',
              width: 150,
              height: 150,
            ),
            Image.network('https://picsum.photos/250?image=9'),
            FadeInImage.memoryNetwork(
              placeholder: kTransparentImage,
              image:
                  'https://docs.flutter.dev/assets/images/dash/dash-fainting.gif',
            ),
          ],
        ),
      ],
    );
  }
}

class _VideoToolbar extends StatelessWidget {
  const _VideoToolbar({required this.controller});

  final VideoPlayerController controller;

  String _format(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString();
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final value = controller.value;
        final totalMs = value.duration.inMilliseconds;
        final max = totalMs <= 0 ? 1.0 : totalMs.toDouble();
        final positionMs = value.position.inMilliseconds.clamp(0, totalMs);
        return ColoredBox(
          color: Colors.black54,
          child: Row(
            children: [
              IconButton(
                color: Colors.white,
                icon: Icon(value.isPlaying ? Icons.pause : Icons.play_arrow),
                onPressed: () {
                  value.isPlaying ? controller.pause() : controller.play();
                },
              ),
              Text(
                _format(value.position),
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
              Expanded(
                child: Slider(
                  value: positionMs.toDouble().clamp(0, max),
                  max: max,
                  onChanged: (milliseconds) {
                    controller.seekTo(
                      Duration(milliseconds: milliseconds.round()),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(
                  _format(value.duration),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();

    // 创建并存储 VideoPlayerController。VideoPlayerController
    // 提供了多个不同的构造函数，用于从资源、文件或互联网播放视频。
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
      ),
    );

    _initializeVideoPlayerFuture = _controller.initialize();

    // 使用控制器循环播放视频。
    _controller.setLooping(true);
  }

  @override
  void dispose() {
    // 确保释放 VideoPlayerController 以释放资源。
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 完成下一步中的代码。
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasError) {
            return Center(child: Text('${snapshot.error}'));
          }
          // 如果 VideoPlayerController 已完成初始化，请使用
          // 它提供的数据来限制视频的纵横比。
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    VideoPlayer(_controller),
                    _VideoToolbar(controller: _controller),
                  ],
                ),
              ),
            ),
          );
        } else {
          // 如果 VideoPlayerController 仍在初始化，则显示
          // 加载微调器。
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}

class FirstRoute extends StatelessWidget {
  FirstRoute({super.key});

  final todos = List.generate(
    20,
    (i) => Todo(
      'Todo ${i + 1}',
      'A description of what needs to be done for Todo ${i + 1}',
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('First Route ${todos.length}')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(todos[index].title),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(todo: todos[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Row(
                children: [
                  ElevatedButton(
                    child: const Text('Open second route'),
                    onPressed: () async {
                      final result = await Navigator.push<String>(
                        context,
                        MaterialPageRoute(builder: (context) => SecondRoute()),
                      );
                      if (!context.mounted || result == null) {
                        return;
                      }

                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(title: Text(result)),
                      );

                      ScaffoldMessenger.of(context)
                        ..removeCurrentSnackBar()
                        ..showSnackBar(SnackBar(content: Text(result)));
                    },
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    child: Text('Open DetailScreen'),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(),
                          // Pass the arguments as part of the RouteSettings. The
                          // DetailScreen reads the arguments from these settings.
                          settings: RouteSettings(
                            arguments:
                                "DetailScreen reads the arguments from these settings.",
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SecondRoute extends StatelessWidget {
  SecondRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Route')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(
              context,
              "Second Route returns the arguments to the previous route.",
            );
          },
          child: const Text('Go back!'),
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  DetailScreen({super.key, this.todo});

  final Todo? todo;

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    final todoSettings = arguments is String ? arguments : '';

    // Use the Todo to create the UI.
    return Scaffold(
      appBar: AppBar(title: Text(todo?.title ?? todoSettings)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [Text(todo?.description ?? todoSettings)]),
      ),
    );
  }
}

class HttpPage extends StatefulWidget {
  const HttpPage({super.key});

  @override
  State<HttpPage> createState() => _HttpPageState();
}

class Album {
  final int id;
  final String title;
  final int? userId;

  const Album({required this.id, required this.title, this.userId});

  factory Album.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {'userId': int? userId, 'id': int id, 'title': String title} => Album(
        userId: userId ?? 0,
        id: id,
        title: title,
      ),
      _ => throw const FormatException('Failed to load album.'),
    };
  }

  factory Album.fromJson2(Map<String, dynamic> json) {
    return switch (json) {
      {'id': int id, 'title': String title} => Album(id: id, title: title),
      _ => throw const FormatException('Failed to load album.'),
    };
  }
}

class _HttpPageState extends State<HttpPage> {
  late Future<Album> futureAlbum;
  Future<Album>? futureCreateAlbum;
  final TextEditingController _controller = TextEditingController();

  late WebSocketChannel channel = WebSocketChannel.connect(
    Uri.parse('wss://echo.websocket.events'),
  );

  Future<Album> fetchAlbum() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/albums/1'),
      // 向后端发送授权头。
      headers: {HttpHeaders.authorizationHeader: 'Basic your_api_token_here'},
    );

    if (response.statusCode == 200) {
      // If the server did return a 200 OK response,
      // then parse the JSON.
      return Album.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load album');
    }
  }

  Future<Album> createAlbum(String title) async {
    final response = await http.post(
      Uri.parse('https://jsonplaceholder.typicode.com/albums'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{'title': title}),
    );

    if (response.statusCode == 201) {
      // 如果服务器返回了 201 CREATED 响应，则解析 JSON。
      return Album.fromJson2(jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      // 如果服务器没有返回 201 CREATED 响应，则抛出异常。
      throw Exception('Failed to create album.');
    }
  }

  @override
  void initState() {
    super.initState();
    futureAlbum = fetchAlbum();
  }

  @override
  void dispose() {
    channel.sink.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Http Page')),
      body: Padding(
        padding: EdgeInsetsGeometry.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Get Album'),
            SizedBox(height: 16),
            FutureBuilder<Album>(
              future: futureAlbum,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Text(snapshot.data!.title);
                } else if (snapshot.hasError) {
                  return Text('${snapshot.error}');
                }

                // By default, show a loading spinner.
                return const CircularProgressIndicator();
              },
            ),
            Divider(height: 16),
            Text('Create Album'),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: 'Enter Title',
                    border: OutlineInputBorder(),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      futureCreateAlbum = createAlbum(_controller.text);
                    });
                  },
                  child: Text('Create Data'),
                ),
                SizedBox(height: 16),
                FutureBuilder<Album>(
                  future: futureCreateAlbum,
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return Text(snapshot.data!.title);
                    } else if (snapshot.hasError) {
                      return Text('${snapshot.error}');
                    }

                    return const CircularProgressIndicator();
                  },
                ),
                Text('WebSocket'),
                ElevatedButton(
                  onPressed: () {
                    channel.sink.add('Hello!');
                  },
                  child: Text('Send Message'),
                ),
                StreamBuilder(
                  stream: channel.stream,
                  builder: (context, snapshot) {
                    return Text(
                      snapshot.hasData ? '${snapshot.data}' : 'no data',
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Photo {
  final int albumId;
  final int id;
  final String title;
  final String url;
  final String thumbnailUrl;

  const Photo({
    required this.albumId,
    required this.id,
    required this.title,
    required this.url,
    required this.thumbnailUrl,
  });

  factory Photo.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'albumId': int albumId,
        'id': int id,
        'title': String title,
        'url': String url,
        'thumbnailUrl': String thumbnailUrl,
      } =>
        Photo(
          albumId: albumId,
          id: id,
          title: title,
          url: url,
          thumbnailUrl: thumbnailUrl,
        ),
      _ => throw const FormatException('Failed to load photo.'),
    };
  }
}

class PhotosList extends StatelessWidget {
  const PhotosList({super.key, required this.photos});

  final List<Photo> photos;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      itemCount: photos.length,
      itemBuilder: (context, index) {
        return Image.network(photos[index].thumbnailUrl);
      },
    );
  }
}

class ParseInServer extends StatefulWidget {
  const ParseInServer({super.key});

  @override
  State<ParseInServer> createState() => _ParseInServerState();
}

class _ParseInServerState extends State<ParseInServer> {
  late Future<List<Photo>> futurePhotos;

  // 将响应主体转换为 List<Photo> 的函数。
  List<Photo> parsePhotos(String responseBody) {
    final parsed = (jsonDecode(responseBody) as List)
        .cast<Map<String, dynamic>>();

    return parsed.map<Photo>((json) => Photo.fromJson(json)).toList();
  }

  Future<List<Photo>> fetchPhotos() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/photos'),
    );

    // 使用 compute 函数在单独的 isolate 中运行 parsePhotos。
    return compute(parsePhotos, response.body);
  }

  @override
  void initState() {
    super.initState();
    futurePhotos = fetchPhotos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Parse in Server')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: FutureBuilder<List<Photo>>(
          future: futurePhotos,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(child: Text('An error has occurred!'));
            } else if (snapshot.hasData) {
              return PhotosList(photos: snapshot.data!);
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
