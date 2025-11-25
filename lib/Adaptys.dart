import 'package:flutter/material.dart';
import 'package:pay/pay.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

// adapty demo mocklar
class Profile {
  static final Profile instance = Profile();
  String fullName = 'Demo User';
  String profileImage = 'https://via.placeholder.com/150';
  TempSubInfo subscriptionInfo = TempSubInfo(isActiveSubscription: false);

  static Profile createDemoProfile() => Profile();

  void updateSubscriptionInfo(TempSubInfo info) {
    subscriptionInfo = info;
  }
}

class TempSubInfo {
  bool isActiveSubscription;
  SubscriptionBundle subscriptionStatus;

  TempSubInfo({
    this.isActiveSubscription = false,
    this.subscriptionStatus = SubscriptionBundle.standard,
  });
}

enum SubscriptionBundle { standard, plus }

class SubscriptionLocalSyncService {
  static SubscriptionLocalSyncService instance(FlutterSecureStorage storage) =>
      SubscriptionLocalSyncService();

  Future<bool> subscriptionSync() async => false;
  Future<void> saveToken(String token) async {}
}

class PaymentService {
  PaymentService();

  Future<List<String>> applePay({required List<PaymentItem> items}) async {
    debugPrint('Apple Pay called with items: $items');
    return ['mock_payment_result'];
  }
}

class NoteModel {
  final String id;
  final String title;
  final String content;
  final DateTime time;

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    required this.time,
  });
}

class NoteCard extends StatelessWidget {
  final NoteModel note;
  const NoteCard({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(note.title),
        subtitle: Text(note.content),
        trailing: Text(note.time.toLocal().toString()),
      ),
    );
  }
}

class NewNoteDialog {
  static Future<NoteModel?> show(BuildContext context) async {
    return NoteModel(
      id: '99',
      title: 'New Note',
      content: 'Demo content',
      time: DateTime.now(),
    );
  }
}

class OfferBottomSheet {
  static void show(BuildContext context, {required VoidCallback plus}) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return ListTile(title: Text('Upgrade to Plus'), onTap: plus);
      },
    );
  }
}

// ------------------ Tek dosya Adaptys ------------------

class Adaptys extends StatefulWidget {
  const Adaptys({super.key});

  @override
  State<Adaptys> createState() => _AdaptysState();
}

class _AdaptysState extends State<Adaptys> with _HomeMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: kToolbarHeight + 16,
        centerTitle: false,
        title: _Profile(
          profile: _profile,
          offterOnPressed: () {
            OfferBottomSheet.show(context, plus: _plus);
          },
          profileOnPressed: () {},
        ),
      ),
      body: _buildNotes(),
    );
  }

  Padding _buildNotes() {
    return Padding(
      padding: const EdgeInsets.only(top: 8, left: 16, right: 16),
      child: _TodoList(notes: _mainList),
    );
  }
}

// ------------------ Mixin ------------------
mixin _HomeMixin on State<Adaptys> {
  late final PaymentService _paymentService;
  late final Profile _profile;

  final List<NoteModel> _mockList = List.generate(
    2,
    (index) => NoteModel(
      id: '$index',
      title: '#$index title',
      content: 'Lorem Ipsum' * index,
      time: DateTime.now().add(Duration(minutes: index)),
    ),
  );

  late List<NoteModel> _mainList;

  @override
  void initState() {
    super.initState();

    _mainList = [..._mockList];
    _profile = Profile.instance;

    // Demo için PaymentService mock
    _paymentService = PaymentService();
  }

  void _plus() async {
    final result = await _paymentService.applePay(
      items: [
        PaymentItem(
          amount: '30',
          label: '30\$ per month',
          status: PaymentItemStatus.final_price,
          type: PaymentItemType.item,
        ),
      ],
    );
    if (result.isEmpty) return;
    debugPrint('$result');
    _saveSubToken('6f98327f-9688-42c5-8d9f-8c4891250e5d');
  }

  void _saveSubToken(String token) async {
    final subLocal = SubscriptionLocalSyncService.instance(
      FlutterSecureStorage(),
    );
    await subLocal.saveToken(token);
    setState(() {
      _profile.updateSubscriptionInfo(
        TempSubInfo(
          isActiveSubscription: true,
          subscriptionStatus: SubscriptionBundle.plus,
        ),
      );
    });
  }
}

// ------------------ Profile widget ------------------

class _Profile extends StatelessWidget {
  const _Profile({
    required this.profileOnPressed,
    required this.offterOnPressed,
    required this.profile,
  });

  final VoidCallback profileOnPressed;
  final VoidCallback offterOnPressed;
  final Profile profile;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: Row(
        children: [
          Text(
            profile.fullName,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Spacer(),
          TextButton(
            onPressed: profile.subscriptionInfo.isActiveSubscription
                ? null
                : offterOnPressed,
            child: const Text('Upgrade'),
          ),
        ],
      ),
    );
  }
}

// ------------------ TodoList widget ------------------

class _TodoList extends StatelessWidget {
  const _TodoList({required this.notes});

  final List<NoteModel> notes;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: notes.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final note = notes[index];
        return NoteCard(note: note);
      },
    );
  }
}

// ------------------ ProfileAvatar placeholder ------------------

class ProfileAvatar extends StatelessWidget {
  final String imageUrl;
  final VoidCallback onPressed;
  const ProfileAvatar({
    super.key,
    required this.imageUrl,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: CircleAvatar(backgroundImage: NetworkImage(imageUrl)),
    );
  }
}
