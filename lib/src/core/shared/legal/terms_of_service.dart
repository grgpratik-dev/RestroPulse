import 'package:restropulse/src/core/shared/legal/legal_document.dart';
import 'package:restropulse/src/core/shared/legal/support_contact.dart';

/// The terms of using RestroPulse, written around what the app really does.
///
/// DRAFT: written to describe the product honestly, not yet reviewed by a
/// lawyer. It must be read and approved before release. Anything that
/// depends on the company (its legal name and address, the governing law
/// and courts) is marked TODO(release). Keep it in step with the app: if a
/// rule below changes in the product, change it here too.
const termsOfService = LegalDocument(
  title: 'Terms of service',
  lastUpdated: '5 December 2026',
  intro:
      'These terms are the agreement between you and ${SupportContact.company} '
      '("we", "us") for using the ${SupportContact.appName} app. By creating '
      'an account or using the app you accept them. If you do not agree, '
      'please do not use the app.',
  sections: [
    LegalSection(
      heading: '1. What RestroPulse is',
      paragraphs: [
        'RestroPulse helps restaurant owners keep track of how their '
            'restaurant is doing: the sales you record, your expenses and '
            'wastage, what each dish costs to make and earns, and insights '
            'drawn from those numbers.',
        'RestroPulse is a tool for your own records and decisions. It does '
            'not take payments, place orders with suppliers, or file anything '
            'with tax or government offices on your behalf.',
      ],
    ),
    LegalSection(
      heading: '2. Your account',
      paragraphs: [
        'You sign in with a one-time code sent to your email address, or '
            'with your Google account. There is no password to look after, so '
            'keep your email account and phone secure: anyone who can open '
            'your email can sign in as you.',
        'Give accurate details and keep them up to date in Personal '
            'information. You are responsible for what is done with your '
            'account.',
        'You must be at least 18, or old enough to make a binding agreement '
            'where you live, to create a restaurant.',
      ],
    ),
    LegalSection(
      heading: '3. Restaurants, owners and viewers',
      paragraphs: [
        'Each account belongs to one restaurant. The person who creates a '
            'restaurant is its owner. The owner can share a join code, and '
            'approve or decline people who ask to join; approved people are '
            'viewers.',
        'Owners can record and change the restaurant\'s menu, sales, '
            'expenses and wastage, and manage who has access. Viewers can see '
            'all of the restaurant\'s figures, menu and records, but cannot '
            'change them.',
        'As an owner, only let in people you trust with your business '
            'figures, and remove viewers who should no longer see them. You '
            'are responsible for having the right to share this information '
            'with them, for example with your staff or partners.',
      ],
    ),
    LegalSection(
      heading: '4. Your content',
      paragraphs: [
        'Everything you put into RestroPulse stays yours: your menu, prices '
            'and costs, sales, expenses, wastage, notes, and the photos you '
            'add (dish photos, your logo, your profile photo and receipts).',
        'You give us permission to store, process and show that content only '
            'so that the app can work for you and the people you have let '
            'into your restaurant. We do not sell it or use it for '
            'advertising.',
        'Only upload photos and text you have the right to use, and do not '
            'put anything unlawful, offensive or harmful into the app. Dish '
            'photos can be opened by anyone who has their link (see the '
            'Privacy policy), so do not use them for anything private.',
      ],
    ),
    LegalSection(
      heading: '5. Figures and insights are estimates',
      paragraphs: [
        'Totals, profit, food cost, margins, the Pulse score and other '
            'insights are calculated from what you and your team record, '
            'using the costs you enter for each dish. They are only as '
            'accurate as that information.',
        'They are meant to help you run your restaurant. They are not '
            'accounting, tax, legal or financial advice, and they do not '
            'replace your books or the advice of a qualified professional.',
      ],
    ),
    LegalSection(
      heading: '6. Fair use',
      bullets: [
        'Do not try to reach another restaurant\'s data, or get around the '
            'limits of your role.',
        'Do not interfere with the app or its servers, or use automated '
            'means to overload them.',
        'Do not copy, resell or reverse-engineer the app, except where the '
            'law allows it.',
      ],
    ),
    LegalSection(
      heading: '7. Availability and changes',
      paragraphs: [
        'We work to keep RestroPulse available and your data safe, but the '
            'app is provided "as is" and may sometimes be unavailable, for '
            'example during maintenance or because of a problem with your '
            'connection or our providers.',
        'We may change, add or remove features. If we change these terms in '
            'a way that matters, we will tell you in the app before the '
            'change takes effect. Using the app after that means you accept '
            'the new terms.',
      ],
    ),
    LegalSection(
      heading: '8. Ending your use',
      paragraphs: [
        'You can stop using RestroPulse at any time and delete your account '
            'from Profile > Personal information > Delete account. If you '
            'are an owner, deleting your account also deletes your '
            'restaurant and everything in it, and its viewers lose access. '
            'This cannot be undone.',
        'We may suspend or close an account that breaks these terms or puts '
            'the app or other users at risk. Where reasonable, we will tell '
            'you first.',
      ],
    ),
    LegalSection(
      heading: '9. Liability',
      paragraphs: [
        'As far as the law allows, we are not liable for indirect losses, '
            'or for losses caused by decisions made using figures from the '
            'app, by information entered incorrectly, or by events outside '
            'our reasonable control. Nothing in these terms limits rights '
            'you have by law that cannot be limited.',
      ],
    ),
    LegalSection(
      // TODO(release): confirm the governing law and courts with a lawyer,
      // and name the operating company and its address.
      heading: '10. Law and contact',
      paragraphs: [
        'These terms are governed by the laws of Nepal, and disputes are '
            'handled by the courts of Nepal, unless the law where you live '
            'says otherwise.',
        'Questions about these terms: ${SupportContact.email}.',
      ],
    ),
  ],
);
