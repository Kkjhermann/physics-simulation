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
    "sourcesChanged",
    "runningChanged",
    "step",
    "get",
    "index",
    "start",
    "stop",
    "addSource",
    "x",
    "y",
    "sourceCount",
    "sourceX",
    "sourceY",
    "moveSource",
    "clearSources",
    "reset",
    "amplitude",
    "frequency",
    "damping",
    "running",
    "width",
    "height"
);
#else  // !QT_MOC_HAS_STRING_DATA
struct qt_meta_stringdata_CLASSWaveSimulationENDCLASS_t {
    uint offsetsAndSizes[56];
    char stringdata0[15];
    char stringdata1[12];
    char stringdata2[1];
    char stringdata3[17];
    char stringdata4[17];
    char stringdata5[15];
    char stringdata6[15];
    char stringdata7[15];
    char stringdata8[5];
    char stringdata9[4];
    char stringdata10[6];
    char stringdata11[6];
    char stringdata12[5];
    char stringdata13[10];
    char stringdata14[2];
    char stringdata15[2];
    char stringdata16[12];
    char stringdata17[8];
    char stringdata18[8];
    char stringdata19[11];
    char stringdata20[13];
    char stringdata21[6];
    char stringdata22[10];
    char stringdata23[10];
    char stringdata24[8];
    char stringdata25[8];
    char stringdata26[6];
    char stringdata27[7];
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
        QT_MOC_LITERAL(77, 14),  // "sourcesChanged"
        QT_MOC_LITERAL(92, 14),  // "runningChanged"
        QT_MOC_LITERAL(107, 4),  // "step"
        QT_MOC_LITERAL(112, 3),  // "get"
        QT_MOC_LITERAL(116, 5),  // "index"
        QT_MOC_LITERAL(122, 5),  // "start"
        QT_MOC_LITERAL(128, 4),  // "stop"
        QT_MOC_LITERAL(133, 9),  // "addSource"
        QT_MOC_LITERAL(143, 1),  // "x"
        QT_MOC_LITERAL(145, 1),  // "y"
        QT_MOC_LITERAL(147, 11),  // "sourceCount"
        QT_MOC_LITERAL(159, 7),  // "sourceX"
        QT_MOC_LITERAL(167, 7),  // "sourceY"
        QT_MOC_LITERAL(175, 10),  // "moveSource"
        QT_MOC_LITERAL(186, 12),  // "clearSources"
        QT_MOC_LITERAL(199, 5),  // "reset"
        QT_MOC_LITERAL(205, 9),  // "amplitude"
        QT_MOC_LITERAL(215, 9),  // "frequency"
        QT_MOC_LITERAL(225, 7),  // "damping"
        QT_MOC_LITERAL(233, 7),  // "running"
        QT_MOC_LITERAL(241, 5),  // "width"
        QT_MOC_LITERAL(247, 6)   // "height"
    },
    "WaveSimulation",
    "dataChanged",
    "",
    "amplitudeChanged",
    "frequencyChanged",
    "dampingChanged",
    "sourcesChanged",
    "runningChanged",
    "step",
    "get",
    "index",
    "start",
    "stop",
    "addSource",
    "x",
    "y",
    "sourceCount",
    "sourceX",
    "sourceY",
    "moveSource",
    "clearSources",
    "reset",
    "amplitude",
    "frequency",
    "damping",
    "running",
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
      17,   14, // methods
       6,  149, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
       6,       // signalCount

 // signals: name, argc, parameters, tag, flags, initial metatype offsets
       1,    0,  116,    2, 0x06,    7 /* Public */,
       3,    0,  117,    2, 0x06,    8 /* Public */,
       4,    0,  118,    2, 0x06,    9 /* Public */,
       5,    0,  119,    2, 0x06,   10 /* Public */,
       6,    0,  120,    2, 0x06,   11 /* Public */,
       7,    0,  121,    2, 0x06,   12 /* Public */,

 // slots: name, argc, parameters, tag, flags, initial metatype offsets
       8,    0,  122,    2, 0x08,   13 /* Private */,

 // methods: name, argc, parameters, tag, flags, initial metatype offsets
       9,    1,  123,    2, 0x102,   14 /* Public | MethodIsConst  */,
      11,    0,  126,    2, 0x02,   16 /* Public */,
      12,    0,  127,    2, 0x02,   17 /* Public */,
      13,    2,  128,    2, 0x02,   18 /* Public */,
      16,    0,  133,    2, 0x102,   21 /* Public | MethodIsConst  */,
      17,    1,  134,    2, 0x102,   22 /* Public | MethodIsConst  */,
      18,    1,  137,    2, 0x102,   24 /* Public | MethodIsConst  */,
      19,    3,  140,    2, 0x02,   26 /* Public */,
      20,    0,  147,    2, 0x02,   30 /* Public */,
      21,    0,  148,    2, 0x02,   31 /* Public */,

 // signals: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // slots: parameters
    QMetaType::Void,

 // methods: parameters
    QMetaType::Double, QMetaType::Int,   10,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int, QMetaType::Int,   14,   15,
    QMetaType::Int,
    QMetaType::Int, QMetaType::Int,   10,
    QMetaType::Int, QMetaType::Int,   10,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::Int,   10,   14,   15,
    QMetaType::Void,
    QMetaType::Void,

 // properties: name, type, flags
      22, QMetaType::Double, 0x00015103, uint(1), 0,
      23, QMetaType::Double, 0x00015103, uint(2), 0,
      24, QMetaType::Double, 0x00015103, uint(3), 0,
      25, QMetaType::Bool, 0x00015001, uint(5), 0,
      26, QMetaType::Int, 0x00015401, uint(-1), 0,
      27, QMetaType::Int, 0x00015401, uint(-1), 0,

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
        // property 'running'
        QtPrivate::TypeAndForceComplete<bool, std::true_type>,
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
        // method 'sourcesChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'runningChanged'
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
        // method 'sourceCount'
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        // method 'sourceX'
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        // method 'sourceY'
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        // method 'moveSource'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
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
        case 4: _t->sourcesChanged(); break;
        case 5: _t->runningChanged(); break;
        case 6: _t->step(); break;
        case 7: { double _r = _t->get((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast< double*>(_a[0]) = std::move(_r); }  break;
        case 8: _t->start(); break;
        case 9: _t->stop(); break;
        case 10: _t->addSource((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[2]))); break;
        case 11: { int _r = _t->sourceCount();
            if (_a[0]) *reinterpret_cast< int*>(_a[0]) = std::move(_r); }  break;
        case 12: { int _r = _t->sourceX((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast< int*>(_a[0]) = std::move(_r); }  break;
        case 13: { int _r = _t->sourceY((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast< int*>(_a[0]) = std::move(_r); }  break;
        case 14: _t->moveSource((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[2])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[3]))); break;
        case 15: _t->clearSources(); break;
        case 16: _t->reset(); break;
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
        {
            using _t = void (WaveSimulation::*)();
            if (_t _q_method = &WaveSimulation::sourcesChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 4;
                return;
            }
        }
        {
            using _t = void (WaveSimulation::*)();
            if (_t _q_method = &WaveSimulation::runningChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 5;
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
        case 3: *reinterpret_cast< bool*>(_v) = _t->running(); break;
        case 4: *reinterpret_cast< int*>(_v) = _t->width(); break;
        case 5: *reinterpret_cast< int*>(_v) = _t->height(); break;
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
        if (_id < 17)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 17;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 17)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 17;
    }else if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 6;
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

// SIGNAL 4
void WaveSimulation::sourcesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void WaveSimulation::runningChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 5, nullptr);
}
QT_WARNING_POP
