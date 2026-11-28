import 'package:flutter/material.dart';

import '../models/random_user.dart';
import '../screens/community_profile_screen.dart';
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
    RandomUser? nextUser;
    String? failure;
    try {
      final loader = widget.loadUser ?? const RandomUserService().fetch;
      nextUser = await loader();
    } on RandomUserException catch (error) {
      failure = error.message;
    } catch (_) {
      failure = 'Unable to load the profile. Please try again.';
    } finally {
      if (mounted) {
        setState(() {
          if (nextUser != null) _user = nextUser;
          _error = failure;
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _user;
    final avatarBuilder = widget.avatarBuilder;
    return Container(
      key: const ValueKey('communityProfileCard'),
      decoration: AppStyle.panel(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (user != null) ...[
            Material(
              color: Colors.transparent,
              child: InkWell(
                key: const ValueKey('openCommunityProfile'),
                borderRadius: BorderRadius.circular(AppStyle.buttonRadius),
                // Capture the displayed object, even if a refresh is pending.
                onTap: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => CommunityProfileScreen(
                      user: user,
                      avatarBuilder: avatarBuilder,
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(child: avatarBuilder?.call(user.pictureUrl) ??
                          UserAvatar(key: ValueKey(user.pictureUrl), url: user.pictureUrl)),
                      const SizedBox(height: 12),
                      Text(user.fullName,
                          key: const ValueKey('communityName'),
                          textAlign: TextAlign.center,
                          style: AppStyle.detailTitle),
                      const SizedBox(height: 4),
                      const Text('Generated sample profile', textAlign: TextAlign.center,
                          style: AppStyle.caption),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                        decoration: BoxDecoration(
                          color: AppStyle.paleGreen,
                          borderRadius: BorderRadius.circular(AppStyle.buttonRadius),
                        ),
                        child: DefaultTextStyle(
                          style: AppStyle.label,
                          child: IconTheme(
                            data: const IconThemeData(color: AppStyle.green),
                            child: AppStyle.actionLabel('View profile details', Icons.arrow_forward),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          if (_loading) ...[
            if (user != null) const SizedBox(height: 12),
            Container(
              key: const ValueKey('communityLoadingPanel'),
              decoration: AppStyle.panel(color: AppStyle.paleGreen),
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  const SizedBox(width: 28, height: 28,
                      child: CircularProgressIndicator(strokeWidth: 3,
                          color: AppStyle.green)),
                  const SizedBox(height: 12),
                  Semantics(
                    liveRegion: true,
                    child: Text(user == null ? 'Loading community profile...' :
                        'Refreshing community profile...', textAlign: TextAlign.center,
                        style: AppStyle.body),
                  ),
                ],
              ),
            ),
          ],
          if (_error != null) ...[
            if (user != null) const SizedBox(height: 12),
            Container(
              key: const ValueKey('communityErrorPanel'),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppStyle.errorSurface,
                border: Border.all(color: AppStyle.errorBorder),
                borderRadius: BorderRadius.circular(AppStyle.buttonRadius),
              ),
              child: Semantics(
                liveRegion: true,
                child: Column(
                  children: [
                    const ExcludeSemantics(child: Icon(Icons.error_outline,
                        color: AppStyle.error, size: 28)),
                    const SizedBox(height: 8),
                    Text(user == null ? 'Unable to load profile' : 'Refresh unsuccessful',
                        textAlign: TextAlign.center,
                        style: AppStyle.cardTitle.copyWith(color: AppStyle.error)),
                    const SizedBox(height: 6),
                    Text(_error!, textAlign: TextAlign.center, style: AppStyle.body),
                    if (user != null) ...[
                      const SizedBox(height: 8),
                      const Text('Previous profile is still displayed.',
                          textAlign: TextAlign.center, style: AppStyle.caption),
                    ],
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          ElevatedButton(
            key: const ValueKey('communityRefresh'),
            onPressed: _loading ? null : _load,
            style: !_loading && _error == null
                ? AppStyle.secondaryButton() : AppStyle.primaryButton(),
            child: AppStyle.actionLabel(
              _loading ? (user == null ? 'Loading...' : 'Refreshing...') :
                  (_error != null ? 'Retry' : 'Refresh'),
              Icons.refresh,
            ),
          ),
        ],
      ),
    );
  }
}
