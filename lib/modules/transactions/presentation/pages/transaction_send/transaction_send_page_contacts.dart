import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:logger/logger.dart';

import '../../../../../core/assets.dart';
import '../../../../../core/theme.dart';
import '../../../../contacts/presentation/bloc/contact_bloc.dart';
import '../../../../contacts/presentation/bloc/contact_event.dart';
import '../../../../contacts/presentation/bloc/contact_state.dart';

class TransactionSendPageContacts extends StatelessWidget {
  //
  const TransactionSendPageContacts({super.key});

  @override
  Widget build(BuildContext context) {
    //
    AppLocalizations traductions = AppLocalizations.of(context)!;
    //
    List<Contact> contacts = [];
    int index = 1;
    //
    final contactBloc = context.read<ContactBloc>();
    //
    late ScrollController scrollController;
    scrollController = ScrollController()
      ..addListener(() {
        if (scrollController.position.pixels ==
            scrollController.position.maxScrollExtent) {
          index++;
          contactBloc.add(ContactMoreEvent(contacts, index));
        }
      });

    return BlocBuilder<ContactBloc, ContactState>(
      bloc: contactBloc,
      builder: (context, state) {
        contacts = state.contacts ?? [];
        if (contacts.isNotEmpty) {
          List<ContactList> contactGroups = groupContacts(contacts);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                traductions.transactionsSendTitleContacts,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall! //
                    .copyWith(color: Themer.neural05Color),
              ),
              const SizedBox(height: 17),
              ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: 100,
                  maxHeight: MediaQuery.of(context).size.height * 0.8,
                ),
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: contactGroups.length,
                  itemBuilder: (context, index) {
                    ContactList contactGroup = contactGroups[index];
                    return _buildContactSection(context, contactGroup);
                  },
                ),
              ),
            ],
          );
        } else {
          return Container();
        }
      },
    );
  }

  Widget _buildContactSection(BuildContext context, ContactList contactGroup) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Text(
          contactGroup.header,
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .copyWith(color: Themer.neural03Color),
        ),
        const SizedBox(height: 8),
        // Contacts in the section
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: contactGroup.contacts.length,
              itemBuilder: (context, index) {
                Contact contact = contactGroup.contacts[index];
                return TransactionSendPageContactItem(contact: contact);
              },
            ),
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}

class TransactionSendPageContactItem extends StatelessWidget {
  ///
  const TransactionSendPageContactItem({
    super.key,
    required this.contact,
  });

  /// Pour écrire des logs
  static final logger = Logger();
  final Contact contact;

  final String _label = "PI";

  @override
  Widget build(BuildContext context) {
    //
    String? alias = _getAliasValue(contact.socialMedias);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      // Avatar
      leading: Stack(
        children: [
          const CircleAvatar(
            backgroundImage: AssetImage(Images.transactionAvatar),
          ),
          if (alias != null)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 18,
                height: 18,
                decoration: const ShapeDecoration(
                  color: Themer.brownColor,
                  shape: CircleBorder(
                      side: BorderSide(width: 2, color: Colors.white)),
                ),
                child: Image.asset(Images.iconsPiBadge),
              ),
            ),
        ],
      ),
      // Contact name
      title: Text(
        contact.displayName,
        style: Theme.of(context).textTheme.headlineSmall,
        overflow: TextOverflow.ellipsis,
      ),
      // Phone number or alias
      subtitle: Text(
        alias ?? (contact.phones.isNotEmpty ? contact.phones[0].number : ''),
        style: Theme.of(context)
            .textTheme
            .displaySmall!
            . //
            copyWith(color: Themer.neural04Color),
      ),
      onTap: () {
        // envoie à un contact
        logger.i(
            'send money to contact: ${contact.displayName} ${contact.phones}');
      },
    );
  }

  String? _getAliasValue(List<SocialMedia> socialMedias) {
    for (var element in socialMedias) {
      if (element.label == SocialMediaLabel.custom &&
          element.customLabel == _label &&
          element.userName.isNotEmpty) {
        return element.userName;
      }
    }
    return null;
  }
}

class ContactList {
  final String header;
  final List<Contact> contacts;

  ContactList({required this.header, required this.contacts});
}

List<ContactList> groupContacts(List<Contact> contacts) {
  Map<String, List<Contact>> groupedContacts = {};
  for (Contact contact in contacts) {
    String firstLetter = contact.displayName.substring(0, 1).toUpperCase();
    groupedContacts[firstLetter] = groupedContacts[firstLetter] ?? [];
    groupedContacts[firstLetter]!.add(contact);
  }

  List<ContactList> result = [];
  for (var entry in groupedContacts.entries) {
    result.add(ContactList(header: entry.key, contacts: entry.value));
  }

  // Sort the result list based on the header (alphabetically)
  result.sort((a, b) => a.header.compareTo(b.header));

  return result;
}
