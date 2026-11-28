import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class RateDialog extends StatelessWidget {
  const RateDialog({super.key});

  static final Uri _playStoreUri = Uri.https(
    'play.google.com',
    '/store/apps/details',
    {'id': 'com.skuu.lifetodo'},
  );

  Future<void> _rateApp(BuildContext context) async {
    var launched = false;

    try {
      launched = await launchUrl(
        _playStoreUri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      launched = false;
    }

    if (!context.mounted) return;

    if (!launched) {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Unable to open the Play Store'),
          content: const Text('Please try again later.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    final closeRateDialog = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        titlePadding: EdgeInsets.zero,
        title: Container(
          color: Colors.pink,
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: const Icon(
            Icons.favorite,
            color: Colors.white,
            size: 48,
          ),
        ),
        content: const Text('Thank you, you are the best.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('I AM THE BEST'),
          ),
        ],
      ),
    );

    if (context.mounted && closeRateDialog == true) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              color: Colors.yellow,
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: const Icon(
                Icons.shop,
                color: Colors.black,
                size: 48,
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Rate the app?',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'You are one of the first people to download the app, '
                'and your feedback is very important.\n\n'
                'Would you mind giving it a rating on the Play Store?',
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.star_border),
                  Icon(Icons.star_border),
                  Icon(Icons.star_border),
                  Icon(Icons.star_border),
                  Icon(Icons.star_border),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          style: TextButton.styleFrom(foregroundColor: Colors.black38),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('NEVER ASK AGAIN'),
        ),
        TextButton(
          style: TextButton.styleFrom(foregroundColor: Colors.blue),
          onPressed: () => _rateApp(context),
          child: const Text('RATE IT'),
        ),
      ],
    );
  }
}
