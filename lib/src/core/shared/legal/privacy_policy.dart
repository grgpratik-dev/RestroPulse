import 'package:restropulse/src/core/shared/legal/legal_document.dart';
import 'package:restropulse/src/core/shared/legal/support_contact.dart';

/// What RestroPulse collects, why, who can see it, and how to remove it,
/// written from what the app really does today.
///
/// DRAFT: not yet reviewed by a lawyer; it must be read and approved before
/// release. Company details and the hosting region are marked
/// TODO(release). Keep it in step with the app: new data, a new provider
/// (analytics, crash reporting, push notifications) or a change to who can
/// see what must be written here before it ships.
const privacyPolicy = LegalDocument(
  title: 'Privacy policy',
  lastUpdated: '5 December 2026',
  intro:
      'This policy explains what information ${SupportContact.appName} '
      'collects, why, who can see it and how you can remove it. '
      '${SupportContact.company} ("we", "us") is responsible for it. In '
      'short: we keep what the app needs to work, your restaurant\'s data is '
      'visible only to the people in your restaurant, we do not sell your '
      'information or show you ads, and you can delete your account in the '
      'app.',
  sections: [
    LegalSection(
      heading: '1. What we collect',
      paragraphs: ['About you:'],
      bullets: [
        'Your email address, used to sign you in. If you sign in with '
            'Google, Google shares your email address and name with us.',
        'Your name, phone number and profile photo, if you add them.',
        'Your role in your restaurant (owner or viewer), and any request to '
            'join a restaurant.',
        'Problem reports you send us from Help & support.',
      ],
    ),
    LegalSection(
      heading: '2. Your restaurant\'s information',
      paragraphs: [
        'What you and your team enter to run the restaurant: its name, '
            'address, phone, logo, country, currency and time zone; menu '
            'categories and dishes with their prices, costs and photos; '
            'orders and what was in them; expenses with their receipts; '
            'wastage; and notes. The time zone is taken from the owner\'s '
            'phone when the restaurant is created, so that "today" matches '
            'the restaurant\'s clock.',
        'Photos you add are made smaller on your phone before they are '
            'uploaded.',
      ],
    ),
    LegalSection(
      heading: '3. What we do not collect',
      bullets: [
        'We do not track your location.',
        'We do not use advertising, or analytics that follow you across '
            'apps or websites.',
        'We do not read your contacts or your photo library: the app only '
            'receives the photos you choose.',
        'We do not take or store payment card details.',
      ],
    ),
    LegalSection(
      heading: '4. Why we use it',
      bullets: [
        'To sign you in and keep your account secure.',
        'To store your restaurant\'s records and calculate its totals, '
            'profit and insights.',
        'To show the right information to the right people in your '
            'restaurant, and let owners manage who has access.',
        'To answer your problem reports and keep the app working.',
      ],
      paragraphs: [
        'We use your information only for these purposes. We never sell it '
            'and never use it for advertising.',
      ],
    ),
    LegalSection(
      heading: '5. Who can see it',
      paragraphs: [
        'Your restaurant\'s figures, records, photos and receipts are '
            'visible only to the members of that restaurant: the owner and '
            'the viewers the owner approved. Members can see each other\'s '
            'names in Members & access; only the owner also sees members\' '
            'email addresses, and the name and email of people asking to '
            'join.',
        'Dish photos are an exception: they are stored with a public link, '
            'so anyone who has a photo\'s link can open it. They are not '
            'listed anywhere, and nothing else about your restaurant can be '
            'reached through them. Logos, profile photos and receipts are '
            'private and shown only through short-lived links.',
        'We do not share your information with anyone else, except service '
            'providers that run the app for us (below), or when the law '
            'requires it.',
      ],
    ),
    LegalSection(
      // TODO(release): name the hosting region once the production project
      // is final.
      heading: '6. Where it is stored',
      paragraphs: [
        'Your information is stored with Supabase, which provides our '
            'database, sign-in and file storage, and is sent over encrypted '
            'connections. Access rules on our database make sure each person '
            'can only reach their own restaurant\'s data. If you sign in '
            'with Google, Google handles that sign-in under its own privacy '
            'policy.',
      ],
    ),
    LegalSection(
      heading: '7. How long we keep it',
      paragraphs: [
        'We keep your information while your account exists. When an owner '
            'replaces or removes a photo, or deletes a dish, the old photo '
            'files are deleted.',
        'You can delete your account at any time from Profile > Personal '
            'information > Delete account. Your profile and photo are '
            'deleted. If you are an owner, your restaurant is deleted too, '
            'with its menu, orders, expenses, wastage, photos and receipts. '
            'If you are a viewer, orders and expenses you recorded stay with '
            'the restaurant, without your name.',
        // TODO(release): confirm how long the hosting provider keeps
        // backups on the chosen plan, and state it here.
        'Deleted information may stay in our providers\' backups for a '
            'limited time before it is removed there too.',
      ],
    ),
    LegalSection(
      heading: '8. Your choices and rights',
      bullets: [
        'See and change your name, phone and photo in Personal information.',
        'Owners can change or delete the restaurant\'s records, and remove '
            'viewers.',
        'Delete your account in the app, as described above.',
        'Ask us for a copy of your information, or to correct or delete '
            'it, by emailing ${SupportContact.email}.',
      ],
    ),
    LegalSection(
      heading: '9. Children',
      paragraphs: [
        'RestroPulse is a business tool and is not meant for children. We '
            'do not knowingly collect information from anyone under 16.',
      ],
    ),
    LegalSection(
      heading: '10. Changes and contact',
      paragraphs: [
        'If we change this policy in a way that matters, we will tell you in '
            'the app before the change takes effect.',
        'Questions or requests about your privacy: ${SupportContact.email}.',
      ],
    ),
  ],
);
