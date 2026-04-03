import 'dart:developer';
import 'package:whatsapp_app/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// final contactsRepositoryProvider = Provider(
//   (ref) {
//     return ContactsRepository(firestore: FirebaseFirestore.instance);
//   },
// );
//
// class ContactsRepository {
//   final FirebaseFirestore firestore;
//
//   ContactsRepository({required this.firestore});
//
//   Future<List<List<UserModel>>> getAllContacts() async {
//     List<UserModel> firebaseContacts = [];
//     List<UserModel> phoneContacts = [];
//
//     try {
//       if (await FlutterContacts.requestPermission()) {The method 'requestPermission' isn't defined for the type 'FlutterContacts'. (Documentation)  Try correcting the name to the name of an existing method, or defining a method named 'requestPermission'.
//         final userCollection = await firestore.collection('users').get();
//         final allContactsInThePhone = await FlutterContacts.getContacts(
//           withProperties: true,
//         );
//
//         bool isContactFound = false;
//
//         for (var contact in allContactsInThePhone) {
//           for (var firebaseContactData in userCollection.docs) {
//             var firebaseContact = UserModel.fromMap(firebaseContactData.data());
//             if (contact.phones[0].number.replaceAll(' ', '') ==
//                 firebaseContact.phoneNumber) {
//               firebaseContacts.add(firebaseContact);
//               isContactFound = true;
//               break;
//             }
//           }
//           if (!isContactFound) {
//             phoneContacts.add(
//               UserModel(
//                 username: contact.displayName,
//                 uid: '',
//                 profileImageUrl: '',
//                 active: false,
//                 lastSeen: 0,
//                 phoneNumber: contact.phones[0].number.replaceAll(' ', ''),
//                 groupId: [],
//               ),
//             );
//           }
//
//           isContactFound = false;
//         }
//       }
//     } catch (e) {
//       log(e.toString());
//     }
//     return [firebaseContacts, phoneContacts];
//   }
// }


final contactsRepositoryProvider = Provider(
      (ref) {
    return ContactsRepository(firestore: FirebaseFirestore.instance);
  },
);

class ContactsRepository {
  final FirebaseFirestore firestore;

  ContactsRepository({required this.firestore});

  Future<List<List<UserModel>>> getAllContacts() async {
    List<UserModel> firebaseContacts = [];
    List<UserModel> phoneContacts = [];

    try {
      final status = await FlutterContacts.permissions.request(
        PermissionType.readWrite,
      );

      if (status == PermissionStatus.granted) {
        final userCollection = await firestore.collection('users').get();

        final allContactsInThePhone = await FlutterContacts.getAll(
          properties: {ContactProperty.phone},
        );

        bool isContactFound = false;

        for (var contact in allContactsInThePhone) {
          if (contact.phones.isEmpty) continue;

          for (var firebaseContactData in userCollection.docs) {
            var firebaseContact = UserModel.fromMap(firebaseContactData.data());

            if (contact.phones[0].number.replaceAll(' ', '') ==
                firebaseContact.phoneNumber) {
              firebaseContacts.add(firebaseContact);
              isContactFound = true;
              break;
            }
          }

          if (!isContactFound) {
            phoneContacts.add(
              UserModel(
                username: contact.name.toString(),
                uid: '',
                profileImageUrl: '',
                active: false,
                lastSeen: 0,
                phoneNumber: contact.phones[0].number.replaceAll(' ', ''),
                groupId: [],
              ),
            );
          }

          isContactFound = false;
        }
      }
    } catch (e) {
      log(e.toString());
    }

    return [firebaseContacts, phoneContacts];
  }
}