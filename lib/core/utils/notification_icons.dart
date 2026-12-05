import 'package:flutter/material.dart';

/// Icon for a notification from its API `type` (provider_on_way,
/// booking_confirmed, new_message, rescheduled, completed, rate_experience,
/// offer), else guessed from the title.
IconData notificationIcon(String title, [String type = '']) {
  switch (type) {
    case 'provider_on_way':
      return Icons.local_shipping_outlined;
    case 'booking_confirmed':
      return Icons.check_circle_outline;
    case 'new_message':
      return Icons.chat_bubble_outline;
    case 'rescheduled':
      return Icons.schedule;
    case 'completed':
      return Icons.inventory_2_outlined;
    case 'rate_experience':
      return Icons.star;
    case 'offer':
      return Icons.card_giftcard;
  }
  final t = title.toLowerCase();
  if (t.contains('way') || t.contains('arriv') || t.contains('dispatch')) {
    return Icons.local_shipping_outlined;
  }
  if (t.contains('confirm')) return Icons.check_circle_outline;
  if (t.contains('message') || t.contains('chat')) {
    return Icons.chat_bubble_outline;
  }
  if (t.contains('reschedul') || t.contains('delay')) {
    return Icons.schedule;
  }
  if (t.contains('complet') || t.contains('deliver')) {
    return Icons.inventory_2_outlined;
  }
  if (t.contains('rate') || t.contains('review')) return Icons.star;
  if (t.contains('cancel')) return Icons.cancel_outlined;
  if (t.contains('offer') || t.contains('reward')) return Icons.card_giftcard;
  return Icons.notifications_none;
}
