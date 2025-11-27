import '../models/contact.dart';
import '../models/event.dart';
import '../models/record.dart';

/// 内存数据库服务（Web兼容）
/// 后续可替换为 shared_preferences / hive / sqflite
class DatabaseService {
  static final List<Contact> _contacts = [];
  static final List<Event> _events = [];
  static final List<GiftRecord> _records = [];
  static int _nextContactId = 1;
  static int _nextEventId = 1;
  static int _nextRecordId = 1;

  // ========== Contact 操作 ==========

  static List<Contact> getAllContacts() => List.from(_contacts);

  static Contact? getContactById(int id) {
    try {
      return _contacts.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  static int saveContact(Contact contact) {
    if (contact.id == 0) {
      contact.id = _nextContactId++;
      _contacts.add(contact);
    } else {
      final index = _contacts.indexWhere((c) => c.id == contact.id);
      if (index >= 0) {
        contact.updatedAt = DateTime.now();
        _contacts[index] = contact;
      }
    }
    return contact.id;
  }

  static bool deleteContact(int id) {
    final index = _contacts.indexWhere((c) => c.id == id);
    if (index >= 0) {
      _contacts.removeAt(index);
      return true;
    }
    return false;
  }

  // ========== Event 操作 ==========

  static List<Event> getAllEvents() {
    final list = List<Event>.from(_events);
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  static Event? getEventById(int id) {
    try {
      return _events.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  static int saveEvent(Event event) {
    if (event.id == 0) {
      event.id = _nextEventId++;
      _events.add(event);
    } else {
      final index = _events.indexWhere((e) => e.id == event.id);
      if (index >= 0) {
        event.updatedAt = DateTime.now();
        _events[index] = event;
      }
    }
    return event.id;
  }

  static bool deleteEvent(int id) {
    final index = _events.indexWhere((e) => e.id == id);
    if (index >= 0) {
      _events.removeAt(index);
      return true;
    }
    return false;
  }

  // ========== GiftRecord 操作 ==========

  static List<GiftRecord> getAllRecords() {
    final list = List<GiftRecord>.from(_records);
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  static List<GiftRecord> getRecordsByContact(int contactId) {
    return _records.where((r) => r.contactId == contactId).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  static List<GiftRecord> getRecordsByEvent(int eventId) {
    return _records.where((r) => r.eventId == eventId).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  static int saveRecord(GiftRecord record) {
    if (record.id == 0) {
      record.id = _nextRecordId++;
      _records.add(record);
    } else {
      final index = _records.indexWhere((r) => r.id == record.id);
      if (index >= 0) {
        record.updatedAt = DateTime.now();
        _records[index] = record;
      }
    }
    return record.id;
  }

  static bool deleteRecord(int id) {
    final index = _records.indexWhere((r) => r.id == id);
    if (index >= 0) {
      _records.removeAt(index);
      return true;
    }
    return false;
  }

  static List<GiftRecord> getRecentRecords({int limit = 10}) {
    final list = getAllRecords();
    return list.take(limit).toList();
  }
}
