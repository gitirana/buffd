/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

enum Platform implements _isc.SerializableModel {
  pc,
  ps5,
  ps4,
  xboxSeries,
  nintendoSwitch,
  nintendoSwitch2,
  steamDeck,
  mobile;

  static Platform fromJson(String name) {
    switch (name) {
      case 'pc':
        return Platform.pc;
      case 'ps5':
        return Platform.ps5;
      case 'ps4':
        return Platform.ps4;
      case 'xboxSeries':
        return Platform.xboxSeries;
      case 'nintendoSwitch':
        return Platform.nintendoSwitch;
      case 'nintendoSwitch2':
        return Platform.nintendoSwitch2;
      case 'steamDeck':
        return Platform.steamDeck;
      case 'mobile':
        return Platform.mobile;
      default:
        throw ArgumentError('Value "$name" cannot be converted to "Platform"');
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
