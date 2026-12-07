/****************************************************************************
** Meta object code from reading C++ file 'wavesimulation.h'
**
** Created by: The Qt Meta Object Compiler version 68 (Qt 6.6.0)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../Simulation/wavesimulation.h"
#include <QtCore/qmetatype.h>

#if __has_include(<QtCore/qtmochelpers.h>)
#include <QtCore/qtmochelpers.h>
#else
QT_BEGIN_MOC_NAMESPACE
#endif


#include <memory>

#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'wavesimulation.h' doesn't include <QObject>."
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
struct qt_meta_stringdata_CLASSWaveSimulationENDCLASS_t {};
static constexpr auto qt_meta_stringdata_CLASSWaveSimulationENDCLASS = QtMocHelpers::stringData(
    "WaveSimulation",
    "dataChanged",
    "",
    "amplitudeChanged",
    "frequencyChanged",
    "dampingChanged",
    "step",
    "get",
    "index",
    "start",
    "stop",
    "addSource",
    "x",
    "y",
    "clearSources",
    "reset",
    "amplitude",
    "frequency",
    "damping",
    "width",
    "height"
);
#else  // !QT_MOC_HAS_STRING_DATA
struct qt_meta_stringdata_CLASSWaveSimulationENDCLASS_t {
    uint offsetsAndSizes[42];
    char stringdata0[15];
    char stringdata1[12];
    char stringdata2[1];
    char stringdata3[17];
    char stringdata4[17];
    char stringdata5[15];
    char stringdata6[5];
    char stringdata7[4];
    char stringdata8[6];
    char stringdata9[6];
    char stringdata10[5];
    char stringdata11[10];
    char stringdata12[2];
    char stringdata13[2];
    char stringdata14[13];
    char stringdata15[6];
    char stringdata16[10];
    char stringdata17[10];
    char stringdata18[8];
    char stringdata19[6];
    char stringdata20[7];
};
#define QT_MOC_LITERAL(ofs, len) \
    uint(sizeof(qt_meta_stringdata_CLASSWaveSimulationENDCLASS_t::offsetsAndSizes) + ofs), len 
Q_CONSTINIT static const qt_meta_stringdata_CLASSWaveSimulationENDCLASS_t qt_meta_stringdata_CLASSWaveSimulationENDCLASS = {
    {
        QT_MOC_LITERAL(0, 14),  // "WaveSimulation"
        QT_MOC_LITERAL(15, 11),  // "dataChanged"
        QT_MOC_LITERAL(27, 0),  // ""
        QT_MOC_LITERAL(28, 16),  // "amplitudeChanged"
        QT_MOC_LITERAL(45, 16),  // "frequencyChanged"
        QT_MOC_LITERAL(62, 14),  // "dampingChanged"
        QT_MOC_LITERAL(77, 4),  // "step"
        QT_MOC_LITERAL(82, 3),  // "get"
        QT_MOC_LITERAL(86, 5),  // "index"
        QT_MOC_LITERAL(92, 5),  // "start"
        QT_MOC_LITERAL(98, 4),  // "stop"
        QT_MOC_LITERAL(103, 9),  // "addSource"
        QT_MOC_LITERAL(113, 1),  // "x"
        QT_MOC_LITERAL(115, 1),  // "y"
        QT_MOC_LITERAL(117, 12),  // "clearSources"
        QT_MOC_LITERAL(130, 5),  // "reset"
        QT_MOC_LITERAL(136, 9),  // "amplitude"
        QT_MOC_LITERAL(146, 9),  // "frequency"
        QT_MOC_LITERAL(156, 7),  // "damping"
        QT_MOC_LITERAL(164, 5),  // "width"
        QT_MOC_LITERAL(170, 6)   // "height"
    },
    "WaveSimulation",
    "dataChanged",
    "",
    "amplitudeChanged",
    "frequencyChanged",
    "dampingChanged",
    "step",
    "get",
    "index",
    "start",
    "stop",
    "addSource",
    "x",
    "y",
    "clearSources",
    "reset",
    "amplitude",
    "frequency",
    "damping",
    "width",
    "height"
};
#undef QT_MOC_LITERAL
#endif // !QT_MOC_HAS_STRING_DATA
} // unnamed namespace

Q_CONSTINIT static const uint qt_meta_data_CLASSWaveSimulationENDCLASS[] = {

 // content:
      12,       // revision
       0,       // classname
       0,    0, // classinfo
      11,   14, // methods
       5,   97, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
       4,       // signalCount

 // signals: name, argc, parameters, tag, flags, initial metatype offsets
       1,    0,   80,    2, 0x06,    6 /* Public */,
       3,    0,   81,    2, 0x06,    7 /* Public */,
       4,    0,   82,    2, 0x06,    8 /* Public */,
       5,    0,   83,    2, 0x06,    9 /* Public */,

 // slots: name, argc, parameters, tag, flags, initial metatype offsets
       6,    0,   84,    2, 0x08,   10 /* Private */,

 // methods: name, argc, parameters, tag, flags, initial metatype offsets
       7,    1,   85,    2, 0x102,   11 /* Public | MethodIsConst  */,
       9,    0,   88,    2, 0x02,   13 /* Public */,
      10,    0,   89,    2, 0x02,   14 /* Public */,
      11,    2,   90,    2, 0x02,   15 /* Public */,
      14,    0,   95,    2, 0x02,   18 /* Public */,
      15,    0,   96,    2, 0x02,   19 /* Public */,

 // signals: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // slots: parameters
    QMetaType::Void,

 // methods: parameters
    QMetaType::Double, QMetaType::Int,    8,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int, QMetaType::Int,   12,   13,
    QMetaType::Void,
    QMetaType::Void,

 // properties: name, type, flags
      16, QMetaType::Double, 0x00015103, uint(1), 0,
      17, QMetaType::Double, 0x00015103, uint(2), 0,
      18, QMetaType::Double, 0x00015103, uint(3), 0,
      19, QMetaType::Int, 0x00015401, uint(-1), 0,
      20, QMetaType::Int, 0x00015401, uint(-1), 0,

       0        // eod
};

Q_CONSTINIT const QMetaObject WaveSimulation::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_meta_stringdata_CLASSWaveSimulationENDCLASS.offsetsAndSizes,
    qt_meta_data_CLASSWaveSimulationENDCLASS,
    qt_static_metacall,
    nullptr,
    qt_incomplete_metaTypeArray<qt_meta_stringdata_CLASSWaveSimulationENDCLASS_t,
        // property 'amplitude'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'frequency'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'damping'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'width'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'height'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // Q_OBJECT / Q_GADGET
        QtPrivate::TypeAndForceComplete<WaveSimulation, std::true_type>,
        // method 'dataChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'amplitudeChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'frequencyChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'dampingChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'step'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'get'
        QtPrivate::TypeAndForceComplete<double, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        // method 'start'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'stop'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'addSource'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        // method 'clearSources'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'reset'
        QtPrivate::TypeAndForceComplete<void, std::false_type>
    >,
    nullptr
} };

void WaveSimulation::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<WaveSimulation *>(_o);
        (void)_t;
        switch (_id) {
        case 0: _t->dataChanged(); break;
        case 1: _t->amplitudeChanged(); break;
        case 2: _t->frequencyChanged(); break;
        case 3: _t->dampingChanged(); break;
        case 4: _t->step(); break;
        case 5: { double _r = _t->get((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast< double*>(_a[0]) = std::move(_r); }  break;
        case 6: _t->start(); break;
        case 7: _t->stop(); break;
        case 8: _t->addSource((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[2]))); break;
        case 9: _t->clearSources(); break;
        case 10: _t->reset(); break;
        default: ;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (WaveSimulation::*)();
            if (_t _q_method = &WaveSimulation::dataChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (WaveSimulation::*)();
            if (_t _q_method = &WaveSimulation::amplitudeChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (WaveSimulation::*)();
            if (_t _q_method = &WaveSimulation::frequencyChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 2;
                return;
            }
        }
        {
            using _t = void (WaveSimulation::*)();
            if (_t _q_method = &WaveSimulation::dampingChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 3;
                return;
            }
        }
    } else if (_c == QMetaObject::ReadProperty) {
        auto *_t = static_cast<WaveSimulation *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast< double*>(_v) = _t->amplitude(); break;
        case 1: *reinterpret_cast< double*>(_v) = _t->frequency(); break;
        case 2: *reinterpret_cast< double*>(_v) = _t->damping(); break;
        case 3: *reinterpret_cast< int*>(_v) = _t->width(); break;
        case 4: *reinterpret_cast< int*>(_v) = _t->height(); break;
        default: break;
        }
    } else if (_c == QMetaObject::WriteProperty) {
        auto *_t = static_cast<WaveSimulation *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 0: _t->setAmplitude(*reinterpret_cast< double*>(_v)); break;
        case 1: _t->setFrequency(*reinterpret_cast< double*>(_v)); break;
        case 2: _t->setDamping(*reinterpret_cast< double*>(_v)); break;
        default: break;
        }
    } else if (_c == QMetaObject::ResetProperty) {
    } else if (_c == QMetaObject::BindableProperty) {
    }
}

const QMetaObject *WaveSimulation::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *WaveSimulation::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_CLASSWaveSimulationENDCLASS.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int WaveSimulation::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 11)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 11;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 11)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 11;
    }else if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 5;
    }
    return _id;
}

// SIGNAL 0
void WaveSimulation::dataChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void WaveSimulation::amplitudeChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void WaveSimulation::frequencyChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void WaveSimulation::dampingChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}
QT_WARNING_POP
