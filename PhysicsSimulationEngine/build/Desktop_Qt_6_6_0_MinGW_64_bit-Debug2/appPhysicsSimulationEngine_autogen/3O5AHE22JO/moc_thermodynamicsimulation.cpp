/****************************************************************************
** Meta object code from reading C++ file 'thermodynamicsimulation.h'
**
** Created by: The Qt Meta Object Compiler version 68 (Qt 6.6.0)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../Simulation/thermodynamicsimulation.h"
#include <QtCore/qmetatype.h>

#if __has_include(<QtCore/qtmochelpers.h>)
#include <QtCore/qtmochelpers.h>
#else
QT_BEGIN_MOC_NAMESPACE
#endif


#include <memory>

#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'thermodynamicsimulation.h' doesn't include <QObject>."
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
struct qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS_t {};
static constexpr auto qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS = QtMocHelpers::stringData(
    "ThermodynamicSimulation",
    "parametersChanged",
    "",
    "fieldChanged",
    "timeChanged",
    "runningChanged",
    "start",
    "stop",
    "reset",
    "setSourcePosition",
    "x",
    "y",
    "step",
    "temperatureAt",
    "roomWidth",
    "roomDepth",
    "initialTemperature",
    "outsideTemperature",
    "sourceTemperature",
    "sourceX",
    "sourceY",
    "sourceRadius",
    "thermalDiffusivity",
    "wallExchangeRate",
    "simulationSpeed",
    "sourceEnabled",
    "gridColumns",
    "gridRows",
    "temperatures",
    "minTemperature",
    "maxTemperature",
    "averageTemperature",
    "time",
    "running"
);
#else  // !QT_MOC_HAS_STRING_DATA
struct qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS_t {
    uint offsetsAndSizes[68];
    char stringdata0[24];
    char stringdata1[18];
    char stringdata2[1];
    char stringdata3[13];
    char stringdata4[12];
    char stringdata5[15];
    char stringdata6[6];
    char stringdata7[5];
    char stringdata8[6];
    char stringdata9[18];
    char stringdata10[2];
    char stringdata11[2];
    char stringdata12[5];
    char stringdata13[14];
    char stringdata14[10];
    char stringdata15[10];
    char stringdata16[19];
    char stringdata17[19];
    char stringdata18[18];
    char stringdata19[8];
    char stringdata20[8];
    char stringdata21[13];
    char stringdata22[19];
    char stringdata23[17];
    char stringdata24[16];
    char stringdata25[14];
    char stringdata26[12];
    char stringdata27[9];
    char stringdata28[13];
    char stringdata29[15];
    char stringdata30[15];
    char stringdata31[19];
    char stringdata32[5];
    char stringdata33[8];
};
#define QT_MOC_LITERAL(ofs, len) \
    uint(sizeof(qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS_t::offsetsAndSizes) + ofs), len 
Q_CONSTINIT static const qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS_t qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS = {
    {
        QT_MOC_LITERAL(0, 23),  // "ThermodynamicSimulation"
        QT_MOC_LITERAL(24, 17),  // "parametersChanged"
        QT_MOC_LITERAL(42, 0),  // ""
        QT_MOC_LITERAL(43, 12),  // "fieldChanged"
        QT_MOC_LITERAL(56, 11),  // "timeChanged"
        QT_MOC_LITERAL(68, 14),  // "runningChanged"
        QT_MOC_LITERAL(83, 5),  // "start"
        QT_MOC_LITERAL(89, 4),  // "stop"
        QT_MOC_LITERAL(94, 5),  // "reset"
        QT_MOC_LITERAL(100, 17),  // "setSourcePosition"
        QT_MOC_LITERAL(118, 1),  // "x"
        QT_MOC_LITERAL(120, 1),  // "y"
        QT_MOC_LITERAL(122, 4),  // "step"
        QT_MOC_LITERAL(127, 13),  // "temperatureAt"
        QT_MOC_LITERAL(141, 9),  // "roomWidth"
        QT_MOC_LITERAL(151, 9),  // "roomDepth"
        QT_MOC_LITERAL(161, 18),  // "initialTemperature"
        QT_MOC_LITERAL(180, 18),  // "outsideTemperature"
        QT_MOC_LITERAL(199, 17),  // "sourceTemperature"
        QT_MOC_LITERAL(217, 7),  // "sourceX"
        QT_MOC_LITERAL(225, 7),  // "sourceY"
        QT_MOC_LITERAL(233, 12),  // "sourceRadius"
        QT_MOC_LITERAL(246, 18),  // "thermalDiffusivity"
        QT_MOC_LITERAL(265, 16),  // "wallExchangeRate"
        QT_MOC_LITERAL(282, 15),  // "simulationSpeed"
        QT_MOC_LITERAL(298, 13),  // "sourceEnabled"
        QT_MOC_LITERAL(312, 11),  // "gridColumns"
        QT_MOC_LITERAL(324, 8),  // "gridRows"
        QT_MOC_LITERAL(333, 12),  // "temperatures"
        QT_MOC_LITERAL(346, 14),  // "minTemperature"
        QT_MOC_LITERAL(361, 14),  // "maxTemperature"
        QT_MOC_LITERAL(376, 18),  // "averageTemperature"
        QT_MOC_LITERAL(395, 4),  // "time"
        QT_MOC_LITERAL(400, 7)   // "running"
    },
    "ThermodynamicSimulation",
    "parametersChanged",
    "",
    "fieldChanged",
    "timeChanged",
    "runningChanged",
    "start",
    "stop",
    "reset",
    "setSourcePosition",
    "x",
    "y",
    "step",
    "temperatureAt",
    "roomWidth",
    "roomDepth",
    "initialTemperature",
    "outsideTemperature",
    "sourceTemperature",
    "sourceX",
    "sourceY",
    "sourceRadius",
    "thermalDiffusivity",
    "wallExchangeRate",
    "simulationSpeed",
    "sourceEnabled",
    "gridColumns",
    "gridRows",
    "temperatures",
    "minTemperature",
    "maxTemperature",
    "averageTemperature",
    "time",
    "running"
};
#undef QT_MOC_LITERAL
#endif // !QT_MOC_HAS_STRING_DATA
} // unnamed namespace

Q_CONSTINIT static const uint qt_meta_data_CLASSThermodynamicSimulationENDCLASS[] = {

 // content:
      12,       // revision
       0,       // classname
       0,    0, // classinfo
      10,   14, // methods
      20,   92, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
       4,       // signalCount

 // signals: name, argc, parameters, tag, flags, initial metatype offsets
       1,    0,   74,    2, 0x06,   21 /* Public */,
       3,    0,   75,    2, 0x06,   22 /* Public */,
       4,    0,   76,    2, 0x06,   23 /* Public */,
       5,    0,   77,    2, 0x06,   24 /* Public */,

 // slots: name, argc, parameters, tag, flags, initial metatype offsets
       6,    0,   78,    2, 0x0a,   25 /* Public */,
       7,    0,   79,    2, 0x0a,   26 /* Public */,
       8,    0,   80,    2, 0x0a,   27 /* Public */,
       9,    2,   81,    2, 0x0a,   28 /* Public */,
      12,    0,   86,    2, 0x08,   31 /* Private */,

 // methods: name, argc, parameters, tag, flags, initial metatype offsets
      13,    2,   87,    2, 0x102,   32 /* Public | MethodIsConst  */,

 // signals: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // slots: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Double, QMetaType::Double,   10,   11,
    QMetaType::Void,

 // methods: parameters
    QMetaType::Double, QMetaType::Double, QMetaType::Double,   10,   11,

 // properties: name, type, flags
      14, QMetaType::Double, 0x00015103, uint(0), 0,
      15, QMetaType::Double, 0x00015103, uint(0), 0,
      16, QMetaType::Double, 0x00015103, uint(0), 0,
      17, QMetaType::Double, 0x00015103, uint(0), 0,
      18, QMetaType::Double, 0x00015103, uint(0), 0,
      19, QMetaType::Double, 0x00015103, uint(0), 0,
      20, QMetaType::Double, 0x00015103, uint(0), 0,
      21, QMetaType::Double, 0x00015103, uint(0), 0,
      22, QMetaType::Double, 0x00015103, uint(0), 0,
      23, QMetaType::Double, 0x00015103, uint(0), 0,
      24, QMetaType::Double, 0x00015103, uint(0), 0,
      25, QMetaType::Bool, 0x00015103, uint(0), 0,
      26, QMetaType::Int, 0x00015401, uint(-1), 0,
      27, QMetaType::Int, 0x00015401, uint(-1), 0,
      28, QMetaType::QVariantList, 0x00015001, uint(1), 0,
      29, QMetaType::Double, 0x00015001, uint(1), 0,
      30, QMetaType::Double, 0x00015001, uint(1), 0,
      31, QMetaType::Double, 0x00015001, uint(1), 0,
      32, QMetaType::Double, 0x00015001, uint(2), 0,
      33, QMetaType::Bool, 0x00015001, uint(3), 0,

       0        // eod
};

Q_CONSTINIT const QMetaObject ThermodynamicSimulation::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS.offsetsAndSizes,
    qt_meta_data_CLASSThermodynamicSimulationENDCLASS,
    qt_static_metacall,
    nullptr,
    qt_incomplete_metaTypeArray<qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS_t,
        // property 'roomWidth'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'roomDepth'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'initialTemperature'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'outsideTemperature'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'sourceTemperature'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'sourceX'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'sourceY'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'sourceRadius'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'thermalDiffusivity'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'wallExchangeRate'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'simulationSpeed'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'sourceEnabled'
        QtPrivate::TypeAndForceComplete<bool, std::true_type>,
        // property 'gridColumns'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'gridRows'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'temperatures'
        QtPrivate::TypeAndForceComplete<QVariantList, std::true_type>,
        // property 'minTemperature'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'maxTemperature'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'averageTemperature'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'time'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'running'
        QtPrivate::TypeAndForceComplete<bool, std::true_type>,
        // Q_OBJECT / Q_GADGET
        QtPrivate::TypeAndForceComplete<ThermodynamicSimulation, std::true_type>,
        // method 'parametersChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'fieldChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'timeChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'runningChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'start'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'stop'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'reset'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'setSourcePosition'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<double, std::false_type>,
        QtPrivate::TypeAndForceComplete<double, std::false_type>,
        // method 'step'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'temperatureAt'
        QtPrivate::TypeAndForceComplete<double, std::false_type>,
        QtPrivate::TypeAndForceComplete<double, std::false_type>,
        QtPrivate::TypeAndForceComplete<double, std::false_type>
    >,
    nullptr
} };

void ThermodynamicSimulation::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<ThermodynamicSimulation *>(_o);
        (void)_t;
        switch (_id) {
        case 0: _t->parametersChanged(); break;
        case 1: _t->fieldChanged(); break;
        case 2: _t->timeChanged(); break;
        case 3: _t->runningChanged(); break;
        case 4: _t->start(); break;
        case 5: _t->stop(); break;
        case 6: _t->reset(); break;
        case 7: _t->setSourcePosition((*reinterpret_cast< std::add_pointer_t<double>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<double>>(_a[2]))); break;
        case 8: _t->step(); break;
        case 9: { double _r = _t->temperatureAt((*reinterpret_cast< std::add_pointer_t<double>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<double>>(_a[2])));
            if (_a[0]) *reinterpret_cast< double*>(_a[0]) = std::move(_r); }  break;
        default: ;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::parametersChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::fieldChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::timeChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 2;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::runningChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 3;
                return;
            }
        }
    } else if (_c == QMetaObject::ReadProperty) {
        auto *_t = static_cast<ThermodynamicSimulation *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast< double*>(_v) = _t->roomWidth(); break;
        case 1: *reinterpret_cast< double*>(_v) = _t->roomDepth(); break;
        case 2: *reinterpret_cast< double*>(_v) = _t->initialTemperature(); break;
        case 3: *reinterpret_cast< double*>(_v) = _t->outsideTemperature(); break;
        case 4: *reinterpret_cast< double*>(_v) = _t->sourceTemperature(); break;
        case 5: *reinterpret_cast< double*>(_v) = _t->sourceX(); break;
        case 6: *reinterpret_cast< double*>(_v) = _t->sourceY(); break;
        case 7: *reinterpret_cast< double*>(_v) = _t->sourceRadius(); break;
        case 8: *reinterpret_cast< double*>(_v) = _t->thermalDiffusivity(); break;
        case 9: *reinterpret_cast< double*>(_v) = _t->wallExchangeRate(); break;
        case 10: *reinterpret_cast< double*>(_v) = _t->simulationSpeed(); break;
        case 11: *reinterpret_cast< bool*>(_v) = _t->sourceEnabled(); break;
        case 12: *reinterpret_cast< int*>(_v) = _t->gridColumns(); break;
        case 13: *reinterpret_cast< int*>(_v) = _t->gridRows(); break;
        case 14: *reinterpret_cast< QVariantList*>(_v) = _t->temperatures(); break;
        case 15: *reinterpret_cast< double*>(_v) = _t->minTemperature(); break;
        case 16: *reinterpret_cast< double*>(_v) = _t->maxTemperature(); break;
        case 17: *reinterpret_cast< double*>(_v) = _t->averageTemperature(); break;
        case 18: *reinterpret_cast< double*>(_v) = _t->time(); break;
        case 19: *reinterpret_cast< bool*>(_v) = _t->running(); break;
        default: break;
        }
    } else if (_c == QMetaObject::WriteProperty) {
        auto *_t = static_cast<ThermodynamicSimulation *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 0: _t->setRoomWidth(*reinterpret_cast< double*>(_v)); break;
        case 1: _t->setRoomDepth(*reinterpret_cast< double*>(_v)); break;
        case 2: _t->setInitialTemperature(*reinterpret_cast< double*>(_v)); break;
        case 3: _t->setOutsideTemperature(*reinterpret_cast< double*>(_v)); break;
        case 4: _t->setSourceTemperature(*reinterpret_cast< double*>(_v)); break;
        case 5: _t->setSourceX(*reinterpret_cast< double*>(_v)); break;
        case 6: _t->setSourceY(*reinterpret_cast< double*>(_v)); break;
        case 7: _t->setSourceRadius(*reinterpret_cast< double*>(_v)); break;
        case 8: _t->setThermalDiffusivity(*reinterpret_cast< double*>(_v)); break;
        case 9: _t->setWallExchangeRate(*reinterpret_cast< double*>(_v)); break;
        case 10: _t->setSimulationSpeed(*reinterpret_cast< double*>(_v)); break;
        case 11: _t->setSourceEnabled(*reinterpret_cast< bool*>(_v)); break;
        default: break;
        }
    } else if (_c == QMetaObject::ResetProperty) {
    } else if (_c == QMetaObject::BindableProperty) {
    }
}

const QMetaObject *ThermodynamicSimulation::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *ThermodynamicSimulation::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int ThermodynamicSimulation::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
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
        _id -= 20;
    }
    return _id;
}

// SIGNAL 0
void ThermodynamicSimulation::parametersChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void ThermodynamicSimulation::fieldChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void ThermodynamicSimulation::timeChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void ThermodynamicSimulation::runningChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}
QT_WARNING_POP
