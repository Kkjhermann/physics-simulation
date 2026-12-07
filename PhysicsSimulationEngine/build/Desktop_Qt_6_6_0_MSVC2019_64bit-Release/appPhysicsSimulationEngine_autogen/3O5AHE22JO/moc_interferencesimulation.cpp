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
    "runningChanged",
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
    "speed",
    "running"
);
#else  // !QT_MOC_HAS_STRING_DATA
struct qt_meta_stringdata_CLASSInterferenceSimulationENDCLASS_t {
    uint offsetsAndSizes[40];
    char stringdata0[23];
    char stringdata1[12];
    char stringdata2[1];
    char stringdata3[18];
    char stringdata4[13];
    char stringdata5[15];
    char stringdata6[5];
    char stringdata7[4];
    char stringdata8[6];
    char stringdata9[10];
    char stringdata10[2];
    char stringdata11[2];
    char stringdata12[13];
    char stringdata13[6];
    char stringdata14[5];
    char stringdata15[6];
    char stringdata16[7];
    char stringdata17[11];
    char stringdata18[6];
    char stringdata19[8];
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
        QT_MOC_LITERAL(67, 14),  // "runningChanged"
        QT_MOC_LITERAL(82, 4),  // "step"
        QT_MOC_LITERAL(87, 3),  // "get"
        QT_MOC_LITERAL(91, 5),  // "index"
        QT_MOC_LITERAL(97, 9),  // "addSource"
        QT_MOC_LITERAL(107, 1),  // "x"
        QT_MOC_LITERAL(109, 1),  // "y"
        QT_MOC_LITERAL(111, 12),  // "clearSources"
        QT_MOC_LITERAL(124, 5),  // "start"
        QT_MOC_LITERAL(130, 4),  // "stop"
        QT_MOC_LITERAL(135, 5),  // "width"
        QT_MOC_LITERAL(141, 6),  // "height"
        QT_MOC_LITERAL(148, 10),  // "wavelength"
        QT_MOC_LITERAL(159, 5),  // "speed"
        QT_MOC_LITERAL(165, 7)   // "running"
    },
    "InterferenceSimulation",
    "dataChanged",
    "",
    "wavelengthChanged",
    "speedChanged",
    "runningChanged",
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
    "speed",
    "running"
};
#undef QT_MOC_LITERAL
#endif // !QT_MOC_HAS_STRING_DATA
} // unnamed namespace

Q_CONSTINIT static const uint qt_meta_data_CLASSInterferenceSimulationENDCLASS[] = {

 // content:
      12,       // revision
       0,       // classname
       0,    0, // classinfo
      10,   14, // methods
       5,   90, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
       4,       // signalCount

 // signals: name, argc, parameters, tag, flags, initial metatype offsets
       1,    0,   74,    2, 0x06,    6 /* Public */,
       3,    0,   75,    2, 0x06,    7 /* Public */,
       4,    0,   76,    2, 0x06,    8 /* Public */,
       5,    0,   77,    2, 0x06,    9 /* Public */,

 // slots: name, argc, parameters, tag, flags, initial metatype offsets
       6,    0,   78,    2, 0x08,   10 /* Private */,

 // methods: name, argc, parameters, tag, flags, initial metatype offsets
       7,    1,   79,    2, 0x102,   11 /* Public | MethodIsConst  */,
       9,    2,   82,    2, 0x02,   13 /* Public */,
      12,    0,   87,    2, 0x02,   16 /* Public */,
      13,    0,   88,    2, 0x02,   17 /* Public */,
      14,    0,   89,    2, 0x02,   18 /* Public */,

 // signals: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // slots: parameters
    QMetaType::Void,

 // methods: parameters
    QMetaType::Double, QMetaType::Int,    8,
    QMetaType::Void, QMetaType::Int, QMetaType::Int,   10,   11,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // properties: name, type, flags
      15, QMetaType::Int, 0x00015401, uint(-1), 0,
      16, QMetaType::Int, 0x00015401, uint(-1), 0,
      17, QMetaType::Double, 0x00015103, uint(1), 0,
      18, QMetaType::Double, 0x00015103, uint(2), 0,
      19, QMetaType::Bool, 0x00015001, uint(3), 0,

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
        // property 'running'
        QtPrivate::TypeAndForceComplete<bool, std::true_type>,
        // Q_OBJECT / Q_GADGET
        QtPrivate::TypeAndForceComplete<InterferenceSimulation, std::true_type>,
        // method 'dataChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'wavelengthChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'speedChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'runningChanged'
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
        case 3: _t->runningChanged(); break;
        case 4: _t->step(); break;
        case 5: { double _r = _t->get((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast< double*>(_a[0]) = std::move(_r); }  break;
        case 6: _t->addSource((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[2]))); break;
        case 7: _t->clearSources(); break;
        case 8: _t->start(); break;
        case 9: _t->stop(); break;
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
        {
            using _t = void (InterferenceSimulation::*)();
            if (_t _q_method = &InterferenceSimulation::runningChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 3;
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
        case 4: *reinterpret_cast< bool*>(_v) = _t->running(); break;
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
        if (_id < 10)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 10;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 10)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 10;
    }else if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 5;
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

// SIGNAL 3
void InterferenceSimulation::runningChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}
QT_WARNING_POP
