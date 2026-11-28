import 'package:flutter/material.dart';

import '../models/random_user.dart';
import '../services/random_user_service.dart';
import '../theme/app_style.dart';
import 'user_avatar.dart';

typedef RandomUserLoader = Future<RandomUser> Function();

// Lab 7: keep asynchronous state local to this section of Home.
class CommunityProfileCard extends StatefulWidget {
  const CommunityProfileCard({super.key, this.loadUser, this.avatarBuilder});

  // Optional injection allows controlled tests without contacting the live API.
  final RandomUserLoader? loadUser;
  final Widget Function(String url)? avatarBuilder;

  @override
  State<CommunityProfileCard> createState() => _CommunityProfileCardState();
}

class _CommunityProfileCardState extends State<CommunityProfileCard> {
  RandomUser? _user;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!mounted || _loading) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final loader = widget.loadUser ?? const RandomUserService().fetch;
      final user = await loader();
      if (!mounted) return;
      setState(() => _user = user);
    } on RandomUserException catch (error) {
      if (!mounted) return;
      setState(() => _error = error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _error = 'Unable to load the profile. Please try again.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _user;
    return Container(
      key: const ValueKey('communityProfileCard'),
      decoration: AppStyle.panel(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (user != null) ...[
            Center(child: widget.avatarBuilder?.call(user.pictureUrl) ??
                UserAvatar(key: ValueKey(user.pictureUrl), url: user.pictureUrl)),
            const SizedBox(height: 12),
            Text(user.fullName,
                key: const ValueKey('communityName'),
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppStyle.ink, fontSize: 22,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            const Text('Generated sample profile', textAlign: TextAlign.center,
                style: TextStyle(color: AppStyle.muted, fontSize: 12)),
          ],
          if (_loading) ...[
            if (user != null) const SizedBox(height: 12),
            const Center(child: SizedBox(width: 28, height: 28,
                child: CircularProgressIndicator(strokeWidth: 3))),
            const SizedBox(height: 12),
            Text(user == null ? 'Loading community profile...' :
                'Refreshing community profile...', textAlign: TextAlign.center,
                style: AppStyle.body),
          ],
          if (_error != null) ...[
            if (user != null) const SizedBox(height: 12),
            const Icon(Icons.error_outline, color: Color(0xFFA24738), size: 28),
            const SizedBox(height: 8),
            Text(user == null ? 'Unable to load profile' : 'Refresh unsuccessful',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppStyle.ink,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(_error!, textAlign: TextAlign.center, style: AppStyle.body),
            if (user != null) const Text('Previous profile is still displayed.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppStyle.muted, fontSize: 12)),
          ],
          const SizedBox(height: 16),
          ElevatedButton(
            key: const ValueKey('communityRefresh'),
            onPressed: _loading ? null : _load,
            child: Text(_loading ? (user == null ? 'Loading...' : 'Refreshing...') :
                (_error != null ? 'Retry' : 'Refresh')),
          ),
        ],
      ),
    );
  }
}
