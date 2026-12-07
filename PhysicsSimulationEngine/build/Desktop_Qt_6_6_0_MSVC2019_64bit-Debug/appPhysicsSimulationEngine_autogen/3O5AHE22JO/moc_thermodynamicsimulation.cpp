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
    "temperatureChanged",
    "",
    "pressureChanged",
    "volumeChanged",
    "amountChanged",
    "heatInputChanged",
    "volumeRateChanged",
    "ambientTemperatureChanged",
    "heatTransferCoefficientChanged",
    "internalEnergyChanged",
    "heatTransferredChanged",
    "workChanged",
    "timeChanged",
    "runningChanged",
    "pressureHistoryChanged",
    "volumeHistoryChanged",
    "tempHistoryChanged",
    "start",
    "stop",
    "reset",
    "step",
    "temperature",
    "pressure",
    "volume",
    "amount",
    "heatInput",
    "volumeRate",
    "ambientTemperature",
    "heatTransferCoefficient",
    "internalEnergy",
    "heatTransferred",
    "work",
    "time",
    "running",
    "pressureHistory",
    "volumeHistory",
    "tempHistory"
);
#else  // !QT_MOC_HAS_STRING_DATA
struct qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS_t {
    uint offsetsAndSizes[76];
    char stringdata0[24];
    char stringdata1[19];
    char stringdata2[1];
    char stringdata3[16];
    char stringdata4[14];
    char stringdata5[14];
    char stringdata6[17];
    char stringdata7[18];
    char stringdata8[26];
    char stringdata9[31];
    char stringdata10[22];
    char stringdata11[23];
    char stringdata12[12];
    char stringdata13[12];
    char stringdata14[15];
    char stringdata15[23];
    char stringdata16[21];
    char stringdata17[19];
    char stringdata18[6];
    char stringdata19[5];
    char stringdata20[6];
    char stringdata21[5];
    char stringdata22[12];
    char stringdata23[9];
    char stringdata24[7];
    char stringdata25[7];
    char stringdata26[10];
    char stringdata27[11];
    char stringdata28[19];
    char stringdata29[24];
    char stringdata30[15];
    char stringdata31[16];
    char stringdata32[5];
    char stringdata33[5];
    char stringdata34[8];
    char stringdata35[16];
    char stringdata36[14];
    char stringdata37[12];
};
#define QT_MOC_LITERAL(ofs, len) \
    uint(sizeof(qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS_t::offsetsAndSizes) + ofs), len 
Q_CONSTINIT static const qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS_t qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS = {
    {
        QT_MOC_LITERAL(0, 23),  // "ThermodynamicSimulation"
        QT_MOC_LITERAL(24, 18),  // "temperatureChanged"
        QT_MOC_LITERAL(43, 0),  // ""
        QT_MOC_LITERAL(44, 15),  // "pressureChanged"
        QT_MOC_LITERAL(60, 13),  // "volumeChanged"
        QT_MOC_LITERAL(74, 13),  // "amountChanged"
        QT_MOC_LITERAL(88, 16),  // "heatInputChanged"
        QT_MOC_LITERAL(105, 17),  // "volumeRateChanged"
        QT_MOC_LITERAL(123, 25),  // "ambientTemperatureChanged"
        QT_MOC_LITERAL(149, 30),  // "heatTransferCoefficientChanged"
        QT_MOC_LITERAL(180, 21),  // "internalEnergyChanged"
        QT_MOC_LITERAL(202, 22),  // "heatTransferredChanged"
        QT_MOC_LITERAL(225, 11),  // "workChanged"
        QT_MOC_LITERAL(237, 11),  // "timeChanged"
        QT_MOC_LITERAL(249, 14),  // "runningChanged"
        QT_MOC_LITERAL(264, 22),  // "pressureHistoryChanged"
        QT_MOC_LITERAL(287, 20),  // "volumeHistoryChanged"
        QT_MOC_LITERAL(308, 18),  // "tempHistoryChanged"
        QT_MOC_LITERAL(327, 5),  // "start"
        QT_MOC_LITERAL(333, 4),  // "stop"
        QT_MOC_LITERAL(338, 5),  // "reset"
        QT_MOC_LITERAL(344, 4),  // "step"
        QT_MOC_LITERAL(349, 11),  // "temperature"
        QT_MOC_LITERAL(361, 8),  // "pressure"
        QT_MOC_LITERAL(370, 6),  // "volume"
        QT_MOC_LITERAL(377, 6),  // "amount"
        QT_MOC_LITERAL(384, 9),  // "heatInput"
        QT_MOC_LITERAL(394, 10),  // "volumeRate"
        QT_MOC_LITERAL(405, 18),  // "ambientTemperature"
        QT_MOC_LITERAL(424, 23),  // "heatTransferCoefficient"
        QT_MOC_LITERAL(448, 14),  // "internalEnergy"
        QT_MOC_LITERAL(463, 15),  // "heatTransferred"
        QT_MOC_LITERAL(479, 4),  // "work"
        QT_MOC_LITERAL(484, 4),  // "time"
        QT_MOC_LITERAL(489, 7),  // "running"
        QT_MOC_LITERAL(497, 15),  // "pressureHistory"
        QT_MOC_LITERAL(513, 13),  // "volumeHistory"
        QT_MOC_LITERAL(527, 11)   // "tempHistory"
    },
    "ThermodynamicSimulation",
    "temperatureChanged",
    "",
    "pressureChanged",
    "volumeChanged",
    "amountChanged",
    "heatInputChanged",
    "volumeRateChanged",
    "ambientTemperatureChanged",
    "heatTransferCoefficientChanged",
    "internalEnergyChanged",
    "heatTransferredChanged",
    "workChanged",
    "timeChanged",
    "runningChanged",
    "pressureHistoryChanged",
    "volumeHistoryChanged",
    "tempHistoryChanged",
    "start",
    "stop",
    "reset",
    "step",
    "temperature",
    "pressure",
    "volume",
    "amount",
    "heatInput",
    "volumeRate",
    "ambientTemperature",
    "heatTransferCoefficient",
    "internalEnergy",
    "heatTransferred",
    "work",
    "time",
    "running",
    "pressureHistory",
    "volumeHistory",
    "tempHistory"
};
#undef QT_MOC_LITERAL
#endif // !QT_MOC_HAS_STRING_DATA
} // unnamed namespace

Q_CONSTINIT static const uint qt_meta_data_CLASSThermodynamicSimulationENDCLASS[] = {

 // content:
      12,       // revision
       0,       // classname
       0,    0, // classinfo
      20,   14, // methods
      16,  154, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
      16,       // signalCount

 // signals: name, argc, parameters, tag, flags, initial metatype offsets
       1,    0,  134,    2, 0x06,   17 /* Public */,
       3,    0,  135,    2, 0x06,   18 /* Public */,
       4,    0,  136,    2, 0x06,   19 /* Public */,
       5,    0,  137,    2, 0x06,   20 /* Public */,
       6,    0,  138,    2, 0x06,   21 /* Public */,
       7,    0,  139,    2, 0x06,   22 /* Public */,
       8,    0,  140,    2, 0x06,   23 /* Public */,
       9,    0,  141,    2, 0x06,   24 /* Public */,
      10,    0,  142,    2, 0x06,   25 /* Public */,
      11,    0,  143,    2, 0x06,   26 /* Public */,
      12,    0,  144,    2, 0x06,   27 /* Public */,
      13,    0,  145,    2, 0x06,   28 /* Public */,
      14,    0,  146,    2, 0x06,   29 /* Public */,
      15,    0,  147,    2, 0x06,   30 /* Public */,
      16,    0,  148,    2, 0x06,   31 /* Public */,
      17,    0,  149,    2, 0x06,   32 /* Public */,

 // slots: name, argc, parameters, tag, flags, initial metatype offsets
      18,    0,  150,    2, 0x0a,   33 /* Public */,
      19,    0,  151,    2, 0x0a,   34 /* Public */,
      20,    0,  152,    2, 0x0a,   35 /* Public */,
      21,    0,  153,    2, 0x08,   36 /* Private */,

 // signals: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // slots: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // properties: name, type, flags
      22, QMetaType::Double, 0x00015103, uint(0), 0,
      23, QMetaType::Double, 0x00015001, uint(1), 0,
      24, QMetaType::Double, 0x00015103, uint(2), 0,
      25, QMetaType::Double, 0x00015103, uint(3), 0,
      26, QMetaType::Double, 0x00015103, uint(4), 0,
      27, QMetaType::Double, 0x00015103, uint(5), 0,
      28, QMetaType::Double, 0x00015103, uint(6), 0,
      29, QMetaType::Double, 0x00015103, uint(7), 0,
      30, QMetaType::Double, 0x00015001, uint(8), 0,
      31, QMetaType::Double, 0x00015001, uint(9), 0,
      32, QMetaType::Double, 0x00015001, uint(10), 0,
      33, QMetaType::Double, 0x00015001, uint(11), 0,
      34, QMetaType::Bool, 0x00015001, uint(12), 0,
      35, QMetaType::QVariantList, 0x00015001, uint(13), 0,
      36, QMetaType::QVariantList, 0x00015001, uint(14), 0,
      37, QMetaType::QVariantList, 0x00015001, uint(15), 0,

       0        // eod
};

Q_CONSTINIT const QMetaObject ThermodynamicSimulation::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS.offsetsAndSizes,
    qt_meta_data_CLASSThermodynamicSimulationENDCLASS,
    qt_static_metacall,
    nullptr,
    qt_incomplete_metaTypeArray<qt_meta_stringdata_CLASSThermodynamicSimulationENDCLASS_t,
        // property 'temperature'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'pressure'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'volume'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'amount'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'heatInput'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'volumeRate'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'ambientTemperature'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'heatTransferCoefficient'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'internalEnergy'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'heatTransferred'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'work'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'time'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'running'
        QtPrivate::TypeAndForceComplete<bool, std::true_type>,
        // property 'pressureHistory'
        QtPrivate::TypeAndForceComplete<QVariantList, std::true_type>,
        // property 'volumeHistory'
        QtPrivate::TypeAndForceComplete<QVariantList, std::true_type>,
        // property 'tempHistory'
        QtPrivate::TypeAndForceComplete<QVariantList, std::true_type>,
        // Q_OBJECT / Q_GADGET
        QtPrivate::TypeAndForceComplete<ThermodynamicSimulation, std::true_type>,
        // method 'temperatureChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'pressureChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'volumeChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'amountChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'heatInputChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'volumeRateChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'ambientTemperatureChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'heatTransferCoefficientChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'internalEnergyChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'heatTransferredChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'workChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'timeChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'runningChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'pressureHistoryChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'volumeHistoryChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'tempHistoryChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'start'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'stop'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'reset'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'step'
        QtPrivate::TypeAndForceComplete<void, std::false_type>
    >,
    nullptr
} };

void ThermodynamicSimulation::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<ThermodynamicSimulation *>(_o);
        (void)_t;
        switch (_id) {
        case 0: _t->temperatureChanged(); break;
        case 1: _t->pressureChanged(); break;
        case 2: _t->volumeChanged(); break;
        case 3: _t->amountChanged(); break;
        case 4: _t->heatInputChanged(); break;
        case 5: _t->volumeRateChanged(); break;
        case 6: _t->ambientTemperatureChanged(); break;
        case 7: _t->heatTransferCoefficientChanged(); break;
        case 8: _t->internalEnergyChanged(); break;
        case 9: _t->heatTransferredChanged(); break;
        case 10: _t->workChanged(); break;
        case 11: _t->timeChanged(); break;
        case 12: _t->runningChanged(); break;
        case 13: _t->pressureHistoryChanged(); break;
        case 14: _t->volumeHistoryChanged(); break;
        case 15: _t->tempHistoryChanged(); break;
        case 16: _t->start(); break;
        case 17: _t->stop(); break;
        case 18: _t->reset(); break;
        case 19: _t->step(); break;
        default: ;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::temperatureChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::pressureChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::volumeChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 2;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::amountChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 3;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::heatInputChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 4;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::volumeRateChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 5;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::ambientTemperatureChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 6;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::heatTransferCoefficientChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 7;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::internalEnergyChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 8;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::heatTransferredChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 9;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::workChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 10;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::timeChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 11;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::runningChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 12;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::pressureHistoryChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 13;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::volumeHistoryChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 14;
                return;
            }
        }
        {
            using _t = void (ThermodynamicSimulation::*)();
            if (_t _q_method = &ThermodynamicSimulation::tempHistoryChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 15;
                return;
            }
        }
    } else if (_c == QMetaObject::ReadProperty) {
        auto *_t = static_cast<ThermodynamicSimulation *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast< double*>(_v) = _t->temperature(); break;
        case 1: *reinterpret_cast< double*>(_v) = _t->pressure(); break;
        case 2: *reinterpret_cast< double*>(_v) = _t->volume(); break;
        case 3: *reinterpret_cast< double*>(_v) = _t->amount(); break;
        case 4: *reinterpret_cast< double*>(_v) = _t->heatInput(); break;
        case 5: *reinterpret_cast< double*>(_v) = _t->volumeRate(); break;
        case 6: *reinterpret_cast< double*>(_v) = _t->ambientTemperature(); break;
        case 7: *reinterpret_cast< double*>(_v) = _t->heatTransferCoefficient(); break;
        case 8: *reinterpret_cast< double*>(_v) = _t->internalEnergy(); break;
        case 9: *reinterpret_cast< double*>(_v) = _t->heatTransferred(); break;
        case 10: *reinterpret_cast< double*>(_v) = _t->work(); break;
        case 11: *reinterpret_cast< double*>(_v) = _t->time(); break;
        case 12: *reinterpret_cast< bool*>(_v) = _t->running(); break;
        case 13: *reinterpret_cast< QVariantList*>(_v) = _t->pressureHistory(); break;
        case 14: *reinterpret_cast< QVariantList*>(_v) = _t->volumeHistory(); break;
        case 15: *reinterpret_cast< QVariantList*>(_v) = _t->tempHistory(); break;
        default: break;
        }
    } else if (_c == QMetaObject::WriteProperty) {
        auto *_t = static_cast<ThermodynamicSimulation *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 0: _t->setTemperature(*reinterpret_cast< double*>(_v)); break;
        case 2: _t->setVolume(*reinterpret_cast< double*>(_v)); break;
        case 3: _t->setAmount(*reinterpret_cast< double*>(_v)); break;
        case 4: _t->setHeatInput(*reinterpret_cast< double*>(_v)); break;
        case 5: _t->setVolumeRate(*reinterpret_cast< double*>(_v)); break;
        case 6: _t->setAmbientTemperature(*reinterpret_cast< double*>(_v)); break;
        case 7: _t->setHeatTransferCoefficient(*reinterpret_cast< double*>(_v)); break;
        default: break;
        }
    } else if (_c == QMetaObject::ResetProperty) {
    } else if (_c == QMetaObject::BindableProperty) {
    }
    (void)_a;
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
        if (_id < 20)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 20;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 20)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 20;
    }else if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 16;
    }
    return _id;
}

// SIGNAL 0
void ThermodynamicSimulation::temperatureChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void ThermodynamicSimulation::pressureChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void ThermodynamicSimulation::volumeChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void ThermodynamicSimulation::amountChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void ThermodynamicSimulation::heatInputChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void ThermodynamicSimulation::volumeRateChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 5, nullptr);
}

// SIGNAL 6
void ThermodynamicSimulation::ambientTemperatureChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 6, nullptr);
}

// SIGNAL 7
void ThermodynamicSimulation::heatTransferCoefficientChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 7, nullptr);
}

// SIGNAL 8
void ThermodynamicSimulation::internalEnergyChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 8, nullptr);
}

// SIGNAL 9
void ThermodynamicSimulation::heatTransferredChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 9, nullptr);
}

// SIGNAL 10
void ThermodynamicSimulation::workChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 10, nullptr);
}

// SIGNAL 11
void ThermodynamicSimulation::timeChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 11, nullptr);
}

// SIGNAL 12
void ThermodynamicSimulation::runningChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 12, nullptr);
}

// SIGNAL 13
void ThermodynamicSimulation::pressureHistoryChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 13, nullptr);
}

// SIGNAL 14
void ThermodynamicSimulation::volumeHistoryChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 14, nullptr);
}

// SIGNAL 15
void ThermodynamicSimulation::tempHistoryChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 15, nullptr);
}
QT_WARNING_POP
