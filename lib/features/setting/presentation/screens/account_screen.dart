import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/setting/presentation/formatters/sync_status_format.dart';
import 'package:gym_force/features/setting/presentation/mappers/account_message.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/account/account_layout.dart';
import 'package:gym_force/features/setting/presentation/view_models/account_view_model.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/sync/sync_runner.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/time_format.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The account, opened from Profile: signing in with a code sent by e-mail,
/// and, once signed in, the exchange of data and signing out.
///
/// [onBack] leaves the screen.
class AccountScreen extends HookConsumerWidget {
  const AccountScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(accountViewModelProvider);
    final viewModel = ref.read(accountViewModelProvider.notifier);
    final syncStatus = ref.watch(syncRunnerProvider);
    final email = useState('');
    final code = useState('');
    final codeSentTo = useState<String?>(null);
    final busy = useState(false);
    final l10n = context.l10n;

    void say(String text) =>
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(text)));

    /// Runs [request] with the actions waiting for it; a failure gets a
    /// word, a success runs [then].
    Future<void> send(
      Future<Result<void>> Function() request, {
      required VoidCallback then,
    }) async {
      busy.value = true;
      final result = await request();
      if (!context.mounted) return;
      busy.value = false;
      switch (result) {
        case Ok():
          then();
        case Err(:final error):
          say(signInMessage(error, l10n));
      }
    }

    void requestCode() {
      final address = email.value.trim();
      if (!_looksLikeEmail(address)) {
        say(l10n.settingAccountEnterEmail);
        return;
      }
      send(
        () => viewModel.sendCode(address),
        then: () {
          code.value = '';
          codeSentTo.value = address;
        },
      );
    }

    void signIn() {
      final address = codeSentTo.value;
      if (address == null) return;
      if (code.value.trim().isEmpty) {
        say(l10n.settingAccountEnterCode);
        return;
      }
      // The account shows by itself; the form starts anew for a later
      // sign-in.
      send(
        () => viewModel.signIn(address, code.value),
        then: () {
          code.value = '';
          codeSentTo.value = null;
        },
      );
    }

    Future<void> signOut() async {
      if (await viewModel.signOut() is! Err<void> || !context.mounted) return;
      say(l10n.settingAccountSignOutFailed);
    }

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: AccountLayout(
        ready: account.hasValue,
        account: account.value,
        email: email.value,
        code: code.value,
        codeSentTo: codeSentTo.value,
        busy: busy.value,
        onEmailChanged: (text) => email.value = text,
        onCodeChanged: (text) => code.value = text,
        onCodeRequested: requestCode,
        onSignedIn: signIn,
        onEmailCorrected: () => codeSentTo.value = null,
        syncStatus: formatSyncStatus(
          syncStatus,
          today: ref.watch(todayProvider),
          l10n: l10n,
          clock: (moment) => formatLocalClock(context, moment),
        ),
        onSyncRequested: syncStatus.running
            ? null
            : ref.read(syncRunnerProvider.notifier).run,
        onSignedOut: signOut,
        onBack: onBack,
      ),
    );
  }
}

/// Whether [text] has the shape of an e-mail address. The server has the
/// last word.
bool _looksLikeEmail(String text) =>
    RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(text);
