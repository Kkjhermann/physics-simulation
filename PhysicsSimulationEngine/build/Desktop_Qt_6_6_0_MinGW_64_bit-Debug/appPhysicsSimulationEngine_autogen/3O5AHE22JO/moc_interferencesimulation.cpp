/****************************************************************************
** Meta object code from reading C++ file 'interferencesimulation.h'
**
** Created by: The Qt Meta Object Compiler version 68 (Qt 6.6.0)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../Simulation/interferencesimulation.h"
#include <QtCore/qmetatype.h>

#if __has_include(<QtCore/qtmochelpers.h>)
#include <QtCore/qtmochelpers.h>
#else
QT_BEGIN_MOC_NAMESPACE
#endif


#include <memory>

#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'interferencesimulation.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 68
#error "This file was generated using the moc from 6.6.0. It"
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

#ifdef QT_MOC_HAS_STRINGDATA
struct qt_meta_stringdata_CLASSInterferenceSimulationENDCLASS_t {};
static constexpr auto qt_meta_stringdata_CLASSInterferenceSimulationENDCLASS = QtMocHelpers::stringData(
    "InterferenceSimulation",
    "dataChanged",
    "",
    "wavelengthChanged",
    "speedChanged",
    "step",
    "get",
    "index",
    "addSource",
    "x",
    "y",
    "clearSources",
    "start",
    "stop",
    "width",
    "height",
    "wavelength",
    "speed"
);
#else  // !QT_MOC_HAS_STRING_DATA
struct qt_meta_stringdata_CLASSInterferenceSimulationENDCLASS_t {
    uint offsetsAndSizes[36];
    char stringdata0[23];
    char stringdata1[12];
    char stringdata2[1];
    char stringdata3[18];
    char stringdata4[13];
    char stringdata5[5];
    char stringdata6[4];
    char stringdata7[6];
    char stringdata8[10];
    char stringdata9[2];
    char stringdata10[2];
    char stringdata11[13];
    char stringdata12[6];
    char stringdata13[5];
    char stringdata14[6];
    char stringdata15[7];
    char stringdata16[11];
    char stringdata17[6];
};
#define QT_MOC_LITERAL(ofs, len) \
    uint(sizeof(qt_meta_stringdata_CLASSInterferenceSimulationENDCLASS_t::offsetsAndSizes) + ofs), len 
Q_CONSTINIT static const qt_meta_stringdata_CLASSInterferenceSimulationENDCLASS_t qt_meta_stringdata_CLASSInterferenceSimulationENDCLASS = {
    {
        QT_MOC_LITERAL(0, 22),  // "InterferenceSimulation"
        QT_MOC_LITERAL(23, 11),  // "dataChanged"
        QT_MOC_LITERAL(35, 0),  // ""
        QT_MOC_LITERAL(36, 17),  // "wavelengthChanged"
        QT_MOC_LITERAL(54, 12),  // "speedChanged"
        QT_MOC_LITERAL(67, 4),  // "step"
        QT_MOC_LITERAL(72, 3),  // "get"
        QT_MOC_LITERAL(76, 5),  // "index"
        QT_MOC_LITERAL(82, 9),  // "addSource"
        QT_MOC_LITERAL(92, 1),  // "x"
        QT_MOC_LITERAL(94, 1),  // "y"
        QT_MOC_LITERAL(96, 12),  // "clearSources"
        QT_MOC_LITERAL(109, 5),  // "start"
        QT_MOC_LITERAL(115, 4),  // "stop"
        QT_MOC_LITERAL(120, 5),  // "width"
        QT_MOC_LITERAL(126, 6),  // "height"
        QT_MOC_LITERAL(133, 10),  // "wavelength"
        QT_MOC_LITERAL(144, 5)   // "speed"
    },
    "InterferenceSimulation",
    "dataChanged",
    "",
    "wavelengthChanged",
    "speedChanged",
    "step",
    "get",
    "index",
    "addSource",
    "x",
    "y",
    "clearSources",
    "start",
    "stop",
    "width",
    "height",
    "wavelength",
    "speed"
};
#undef QT_MOC_LITERAL
#endif // !QT_MOC_HAS_STRING_DATA
} // unnamed namespace

Q_CONSTINIT static const uint qt_meta_data_CLASSInterferenceSimulationENDCLASS[] = {

 // content:
      12,       // revision
       0,       // classname
       0,    0, // classinfo
       9,   14, // methods
       4,   83, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
       3,       // signalCount

 // signals: name, argc, parameters, tag, flags, initial metatype offsets
       1,    0,   68,    2, 0x06,    5 /* Public */,
       3,    0,   69,    2, 0x06,    6 /* Public */,
       4,    0,   70,    2, 0x06,    7 /* Public */,

 // slots: name, argc, parameters, tag, flags, initial metatype offsets
       5,    0,   71,    2, 0x08,    8 /* Private */,

 // methods: name, argc, parameters, tag, flags, initial metatype offsets
       6,    1,   72,    2, 0x102,    9 /* Public | MethodIsConst  */,
       8,    2,   75,    2, 0x02,   11 /* Public */,
      11,    0,   80,    2, 0x02,   14 /* Public */,
      12,    0,   81,    2, 0x02,   15 /* Public */,
      13,    0,   82,    2, 0x02,   16 /* Public */,

 // signals: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // slots: parameters
    QMetaType::Void,

 // methods: parameters
    QMetaType::Double, QMetaType::Int,    7,
    QMetaType::Void, QMetaType::Int, QMetaType::Int,    9,   10,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // properties: name, type, flags
      14, QMetaType::Int, 0x00015401, uint(-1), 0,
      15, QMetaType::Int, 0x00015401, uint(-1), 0,
      16, QMetaType::Double, 0x00015103, uint(1), 0,
      17, QMetaType::Double, 0x00015103, uint(2), 0,

       0        // eod
};

Q_CONSTINIT const QMetaObject InterferenceSimulation::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_meta_stringdata_CLASSInterferenceSimulationENDCLASS.offsetsAndSizes,
    qt_meta_data_CLASSInterferenceSimulationENDCLASS,
    qt_static_metacall,
    nullptr,
    qt_incomplete_metaTypeArray<qt_meta_stringdata_CLASSInterferenceSimulationENDCLASS_t,
        // property 'width'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'height'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'wavelength'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'speed'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // Q_OBJECT / Q_GADGET
        QtPrivate::TypeAndForceComplete<InterferenceSimulation, std::true_type>,
        // method 'dataChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'wavelengthChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'speedChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'step'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'get'
        QtPrivate::TypeAndForceComplete<double, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        // method 'addSource'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        // method 'clearSources'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'start'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'stop'
        QtPrivate::TypeAndForceComplete<void, std::false_type>
    >,
    nullptr
} };

void InterferenceSimulation::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<InterferenceSimulation *>(_o);
        (void)_t;
        switch (_id) {
        case 0: _t->dataChanged(); break;
        case 1: _t->wavelengthChanged(); break;
        case 2: _t->speedChanged(); break;
        case 3: _t->step(); break;
        case 4: { double _r = _t->get((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast< double*>(_a[0]) = std::move(_r); }  break;
        case 5: _t->addSource((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[2]))); break;
        case 6: _t->clearSources(); break;
        case 7: _t->start(); break;
        case 8: _t->stop(); break;
        default: ;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (InterferenceSimulation::*)();
            if (_t _q_method = &InterferenceSimulation::dataChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (InterferenceSimulation::*)();
            if (_t _q_method = &InterferenceSimulation::wavelengthChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (InterferenceSimulation::*)();
            if (_t _q_method = &InterferenceSimulation::speedChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 2;
                return;
            }
        }
    } else if (_c == QMetaObject::ReadProperty) {
        auto *_t = static_cast<InterferenceSimulation *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast< int*>(_v) = _t->width(); break;
        case 1: *reinterpret_cast< int*>(_v) = _t->height(); break;
        case 2: *reinterpret_cast< double*>(_v) = _t->wavelength(); break;
        case 3: *reinterpret_cast< double*>(_v) = _t->speed(); break;
        default: break;
        }
    } else if (_c == QMetaObject::WriteProperty) {
        auto *_t = static_cast<InterferenceSimulation *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 2: _t->setWavelength(*reinterpret_cast< double*>(_v)); break;
        case 3: _t->setSpeed(*reinterpret_cast< double*>(_v)); break;
        default: break;
        }
    } else if (_c == QMetaObject::ResetProperty) {
    } else if (_c == QMetaObject::BindableProperty) {
    }
}

const QMetaObject *InterferenceSimulation::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *InterferenceSimulation::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_CLASSInterferenceSimulationENDCLASS.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int InterferenceSimulation::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 9)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 9;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 9)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 9;
    }else if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 4;
    }
    return _id;
}

// SIGNAL 0
void InterferenceSimulation::dataChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void InterferenceSimulation::wavelengthChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void InterferenceSimulation::speedChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}
QT_WARNING_POP
