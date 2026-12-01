import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/user/user_address_models.dart';
import '../providers/location_user_providers.dart';
import '../routes/app_router.dart';
import '../widgets/app_toast.dart';

UserAddressDto? _pick(List<UserAddressDto> list) {
  if (list.isEmpty) return null;
  for (final item in list) {
    if (item.isDefault) return item;
  }
  return list.first;
}

/// Address to deliver an order to, for Place Order buttons.
///
/// Waits for the saved addresses to load (so a slow network is not mistaken
/// for "no address"). With no saved address it opens the location picker
/// and uses the address saved there. Returns `null` when the user still has
/// no address; a toast explains why.
Future<UserAddressDto?> resolveDeliveryAddress(
  BuildContext context,
  WidgetRef ref,
) async {
  List<UserAddressDto> list;
  try {
    list = await ref.read(userAddressesProvider.future);
  } catch (e) {
    if (context.mounted) showAppToast(context, e);
    return null;
  }
  final found = _pick(list);
  if (found != null || !context.mounted) return found;

  showAppToast(context, 'Pick your delivery location to place the order');
  await context.push(AppRouter.selectLocation);
  if (!context.mounted) return null;
  try {
    list = await ref.read(userAddressesProvider.future);
  } catch (_) {
    list = const [];
  }
  final added = _pick(list);
  if (added == null && context.mounted) {
    showAppToast(context, 'Add a delivery address to place the order');
  }
  return added;
}
