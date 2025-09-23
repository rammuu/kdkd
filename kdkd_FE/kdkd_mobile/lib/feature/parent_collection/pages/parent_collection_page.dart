import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_content.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/empty_children_state.dart';
import 'package:kdkd_mobile/feature/parent_common/providers/child_accounts_provider.dart';

class ParentCollectionPage extends ConsumerWidget {
  const ParentCollectionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final childAccounts = ref.watch(childAccountsProvider.notifier).accounts;

    // 자녀가 없을 때 빈 상태 표시
    if (childAccounts.isEmpty) {
      return const EmptyChildrenState();
    }

    return CollectionContent();
  }
}
