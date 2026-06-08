/****************************************************************************
** Meta object code from reading C++ file 'alarmdata.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.11.1)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../alarmdata.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'alarmdata.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.11.1. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

#ifndef Q_CONSTINIT
#define Q_CONSTINIT
#endif

QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
QT_WARNING_DISABLE_GCC("-Wuseless-cast")
namespace {
struct qt_meta_tag_ZN9AlarmDataE_t {};
} // unnamed namespace

template <> constexpr inline auto AlarmData::qt_create_metaobjectdata<qt_meta_tag_ZN9AlarmDataE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "AlarmData",
        "idChanged",
        "",
        "timeChanged",
        "enabledChanged",
        "repeatDaysChanged",
        "melodyIdChanged",
        "melodyUrlChanged",
        "playlistIdChanged",
        "puzzleTypeChanged",
        "vibrationPatternChanged",
        "volumeChanged",
        "durationChanged",
        "snoozeTodayChanged",
        "cannotBeStoppedChanged",
        "id",
        "time",
        "enabled",
        "repeatDays",
        "melodyId",
        "melodyUrl",
        "playlistId",
        "puzzleType",
        "vibrationPattern",
        "volume",
        "duration",
        "snoozeToday",
        "cannotBeStopped"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'idChanged'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'timeChanged'
        QtMocHelpers::SignalData<void()>(3, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'enabledChanged'
        QtMocHelpers::SignalData<void()>(4, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'repeatDaysChanged'
        QtMocHelpers::SignalData<void()>(5, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'melodyIdChanged'
        QtMocHelpers::SignalData<void()>(6, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'melodyUrlChanged'
        QtMocHelpers::SignalData<void()>(7, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'playlistIdChanged'
        QtMocHelpers::SignalData<void()>(8, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'puzzleTypeChanged'
        QtMocHelpers::SignalData<void()>(9, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'vibrationPatternChanged'
        QtMocHelpers::SignalData<void()>(10, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'volumeChanged'
        QtMocHelpers::SignalData<void()>(11, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'durationChanged'
        QtMocHelpers::SignalData<void()>(12, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'snoozeTodayChanged'
        QtMocHelpers::SignalData<void()>(13, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'cannotBeStoppedChanged'
        QtMocHelpers::SignalData<void()>(14, 2, QMC::AccessPublic, QMetaType::Void),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'id'
        QtMocHelpers::PropertyData<int>(15, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 0),
        // property 'time'
        QtMocHelpers::PropertyData<QTime>(16, QMetaType::QTime, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 1),
        // property 'enabled'
        QtMocHelpers::PropertyData<bool>(17, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 2),
        // property 'repeatDays'
        QtMocHelpers::PropertyData<QString>(18, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 3),
        // property 'melodyId'
        QtMocHelpers::PropertyData<QString>(19, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 4),
        // property 'melodyUrl'
        QtMocHelpers::PropertyData<QString>(20, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 5),
        // property 'playlistId'
        QtMocHelpers::PropertyData<QString>(21, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 6),
        // property 'puzzleType'
        QtMocHelpers::PropertyData<QString>(22, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 7),
        // property 'vibrationPattern'
        QtMocHelpers::PropertyData<QString>(23, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 8),
        // property 'volume'
        QtMocHelpers::PropertyData<int>(24, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 9),
        // property 'duration'
        QtMocHelpers::PropertyData<int>(25, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 10),
        // property 'snoozeToday'
        QtMocHelpers::PropertyData<bool>(26, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 11),
        // property 'cannotBeStopped'
        QtMocHelpers::PropertyData<bool>(27, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 12),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<AlarmData, qt_meta_tag_ZN9AlarmDataE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject AlarmData::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN9AlarmDataE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN9AlarmDataE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN9AlarmDataE_t>.metaTypes,
    nullptr
} };

void AlarmData::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<AlarmData *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->idChanged(); break;
        case 1: _t->timeChanged(); break;
        case 2: _t->enabledChanged(); break;
        case 3: _t->repeatDaysChanged(); break;
        case 4: _t->melodyIdChanged(); break;
        case 5: _t->melodyUrlChanged(); break;
        case 6: _t->playlistIdChanged(); break;
        case 7: _t->puzzleTypeChanged(); break;
        case 8: _t->vibrationPatternChanged(); break;
        case 9: _t->volumeChanged(); break;
        case 10: _t->durationChanged(); break;
        case 11: _t->snoozeTodayChanged(); break;
        case 12: _t->cannotBeStoppedChanged(); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::idChanged, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::timeChanged, 1))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::enabledChanged, 2))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::repeatDaysChanged, 3))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::melodyIdChanged, 4))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::melodyUrlChanged, 5))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::playlistIdChanged, 6))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::puzzleTypeChanged, 7))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::vibrationPatternChanged, 8))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::volumeChanged, 9))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::durationChanged, 10))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::snoozeTodayChanged, 11))
            return;
        if (QtMocHelpers::indexOfMethod<void (AlarmData::*)()>(_a, &AlarmData::cannotBeStoppedChanged, 12))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<int*>(_v) = _t->id(); break;
        case 1: *reinterpret_cast<QTime*>(_v) = _t->time(); break;
        case 2: *reinterpret_cast<bool*>(_v) = _t->enabled(); break;
        case 3: *reinterpret_cast<QString*>(_v) = _t->repeatDays(); break;
        case 4: *reinterpret_cast<QString*>(_v) = _t->melodyId(); break;
        case 5: *reinterpret_cast<QString*>(_v) = _t->melodyUrl(); break;
        case 6: *reinterpret_cast<QString*>(_v) = _t->playlistId(); break;
        case 7: *reinterpret_cast<QString*>(_v) = _t->puzzleType(); break;
        case 8: *reinterpret_cast<QString*>(_v) = _t->vibrationPattern(); break;
        case 9: *reinterpret_cast<int*>(_v) = _t->volume(); break;
        case 10: *reinterpret_cast<int*>(_v) = _t->duration(); break;
        case 11: *reinterpret_cast<bool*>(_v) = _t->snoozeToday(); break;
        case 12: *reinterpret_cast<bool*>(_v) = _t->cannotBeStopped(); break;
        default: break;
        }
    }
    if (_c == QMetaObject::WriteProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: _t->setId(*reinterpret_cast<int*>(_v)); break;
        case 1: _t->setTime(*reinterpret_cast<QTime*>(_v)); break;
        case 2: _t->setEnabled(*reinterpret_cast<bool*>(_v)); break;
        case 3: _t->setRepeatDays(*reinterpret_cast<QString*>(_v)); break;
        case 4: _t->setMelodyId(*reinterpret_cast<QString*>(_v)); break;
        case 5: _t->setMelodyUrl(*reinterpret_cast<QString*>(_v)); break;
        case 6: _t->setPlaylistId(*reinterpret_cast<QString*>(_v)); break;
        case 7: _t->setPuzzleType(*reinterpret_cast<QString*>(_v)); break;
        case 8: _t->setVibrationPattern(*reinterpret_cast<QString*>(_v)); break;
        case 9: _t->setVolume(*reinterpret_cast<int*>(_v)); break;
        case 10: _t->setDuration(*reinterpret_cast<int*>(_v)); break;
        case 11: _t->setSnoozeToday(*reinterpret_cast<bool*>(_v)); break;
        case 12: _t->setCannotBeStopped(*reinterpret_cast<bool*>(_v)); break;
        default: break;
        }
    }
}

const QMetaObject *AlarmData::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *AlarmData::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN9AlarmDataE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int AlarmData::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 13)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 13;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 13)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 13;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 13;
    }
    return _id;
}

// SIGNAL 0
void AlarmData::idChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void AlarmData::timeChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void AlarmData::enabledChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void AlarmData::repeatDaysChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void AlarmData::melodyIdChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void AlarmData::melodyUrlChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 5, nullptr);
}

// SIGNAL 6
void AlarmData::playlistIdChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 6, nullptr);
}

// SIGNAL 7
void AlarmData::puzzleTypeChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 7, nullptr);
}

// SIGNAL 8
void AlarmData::vibrationPatternChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 8, nullptr);
}

// SIGNAL 9
void AlarmData::volumeChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 9, nullptr);
}

// SIGNAL 10
void AlarmData::durationChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 10, nullptr);
}

// SIGNAL 11
void AlarmData::snoozeTodayChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 11, nullptr);
}

// SIGNAL 12
void AlarmData::cannotBeStoppedChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 12, nullptr);
}
QT_WARNING_POP
