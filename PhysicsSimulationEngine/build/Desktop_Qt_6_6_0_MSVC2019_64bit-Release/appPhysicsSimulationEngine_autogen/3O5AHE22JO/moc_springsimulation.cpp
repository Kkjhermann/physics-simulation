/****************************************************************************
** Meta object code from reading C++ file 'springsimulation.h'
**
** Created by: The Qt Meta Object Compiler version 68 (Qt 6.6.0)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../Simulation/springsimulation.h"
#include <QtCore/qmetatype.h>

#if __has_include(<QtCore/qtmochelpers.h>)
#include <QtCore/qtmochelpers.h>
#else
QT_BEGIN_MOC_NAMESPACE
#endif


#include <memory>

#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'springsimulation.h' doesn't include <QObject>."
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
struct qt_meta_stringdata_CLASSSpringSimulationENDCLASS_t {};
static constexpr auto qt_meta_stringdata_CLASSSpringSimulationENDCLASS = QtMocHelpers::stringData(
    "SpringSimulation",
    "massChanged",
    "",
    "stiffnessChanged",
    "dampingChanged",
    "gravityChanged",
    "restLengthChanged",
    "positionChanged",
    "velocityChanged",
    "forcesChanged",
    "runningChanged",
    "start",
    "stop",
    "reset",
    "impulse",
    "impulseNs",
    "updateSimulation",
    "mass",
    "stiffness",
    "damping",
    "gravity",
    "restLength",
    "position",
    "velocity",
    "springForce",
    "weightForce",
    "dampingForce",
    "running"
);
#else  // !QT_MOC_HAS_STRING_DATA
struct qt_meta_stringdata_CLASSSpringSimulationENDCLASS_t {
    uint offsetsAndSizes[56];
    char stringdata0[17];
    char stringdata1[12];
    char stringdata2[1];
    char stringdata3[17];
    char stringdata4[15];
    char stringdata5[15];
    char stringdata6[18];
    char stringdata7[16];
    char stringdata8[16];
    char stringdata9[14];
    char stringdata10[15];
    char stringdata11[6];
    char stringdata12[5];
    char stringdata13[6];
    char stringdata14[8];
    char stringdata15[10];
    char stringdata16[17];
    char stringdata17[5];
    char stringdata18[10];
    char stringdata19[8];
    char stringdata20[8];
    char stringdata21[11];
    char stringdata22[9];
    char stringdata23[9];
    char stringdata24[12];
    char stringdata25[12];
    char stringdata26[13];
    char stringdata27[8];
};
#define QT_MOC_LITERAL(ofs, len) \
    uint(sizeof(qt_meta_stringdata_CLASSSpringSimulationENDCLASS_t::offsetsAndSizes) + ofs), len 
Q_CONSTINIT static const qt_meta_stringdata_CLASSSpringSimulationENDCLASS_t qt_meta_stringdata_CLASSSpringSimulationENDCLASS = {
    {
        QT_MOC_LITERAL(0, 16),  // "SpringSimulation"
        QT_MOC_LITERAL(17, 11),  // "massChanged"
        QT_MOC_LITERAL(29, 0),  // ""
        QT_MOC_LITERAL(30, 16),  // "stiffnessChanged"
        QT_MOC_LITERAL(47, 14),  // "dampingChanged"
        QT_MOC_LITERAL(62, 14),  // "gravityChanged"
        QT_MOC_LITERAL(77, 17),  // "restLengthChanged"
        QT_MOC_LITERAL(95, 15),  // "positionChanged"
        QT_MOC_LITERAL(111, 15),  // "velocityChanged"
        QT_MOC_LITERAL(127, 13),  // "forcesChanged"
        QT_MOC_LITERAL(141, 14),  // "runningChanged"
        QT_MOC_LITERAL(156, 5),  // "start"
        QT_MOC_LITERAL(162, 4),  // "stop"
        QT_MOC_LITERAL(167, 5),  // "reset"
        QT_MOC_LITERAL(173, 7),  // "impulse"
        QT_MOC_LITERAL(181, 9),  // "impulseNs"
        QT_MOC_LITERAL(191, 16),  // "updateSimulation"
        QT_MOC_LITERAL(208, 4),  // "mass"
        QT_MOC_LITERAL(213, 9),  // "stiffness"
        QT_MOC_LITERAL(223, 7),  // "damping"
        QT_MOC_LITERAL(231, 7),  // "gravity"
        QT_MOC_LITERAL(239, 10),  // "restLength"
        QT_MOC_LITERAL(250, 8),  // "position"
        QT_MOC_LITERAL(259, 8),  // "velocity"
        QT_MOC_LITERAL(268, 11),  // "springForce"
        QT_MOC_LITERAL(280, 11),  // "weightForce"
        QT_MOC_LITERAL(292, 12),  // "dampingForce"
        QT_MOC_LITERAL(305, 7)   // "running"
    },
    "SpringSimulation",
    "massChanged",
    "",
    "stiffnessChanged",
    "dampingChanged",
    "gravityChanged",
    "restLengthChanged",
    "positionChanged",
    "velocityChanged",
    "forcesChanged",
    "runningChanged",
    "start",
    "stop",
    "reset",
    "impulse",
    "impulseNs",
    "updateSimulation",
    "mass",
    "stiffness",
    "damping",
    "gravity",
    "restLength",
    "position",
    "velocity",
    "springForce",
    "weightForce",
    "dampingForce",
    "running"
};
#undef QT_MOC_LITERAL
#endif // !QT_MOC_HAS_STRING_DATA
} // unnamed namespace

Q_CONSTINIT static const uint qt_meta_data_CLASSSpringSimulationENDCLASS[] = {

 // content:
      12,       // revision
       0,       // classname
       0,    0, // classinfo
      15,   14, // methods
      11,  121, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
       9,       // signalCount

 // signals: name, argc, parameters, tag, flags, initial metatype offsets
       1,    0,  104,    2, 0x06,   12 /* Public */,
       3,    0,  105,    2, 0x06,   13 /* Public */,
       4,    0,  106,    2, 0x06,   14 /* Public */,
       5,    0,  107,    2, 0x06,   15 /* Public */,
       6,    0,  108,    2, 0x06,   16 /* Public */,
       7,    0,  109,    2, 0x06,   17 /* Public */,
       8,    0,  110,    2, 0x06,   18 /* Public */,
       9,    0,  111,    2, 0x06,   19 /* Public */,
      10,    0,  112,    2, 0x06,   20 /* Public */,

 // slots: name, argc, parameters, tag, flags, initial metatype offsets
      11,    0,  113,    2, 0x0a,   21 /* Public */,
      12,    0,  114,    2, 0x0a,   22 /* Public */,
      13,    0,  115,    2, 0x0a,   23 /* Public */,
      14,    1,  116,    2, 0x0a,   24 /* Public */,
      14,    0,  119,    2, 0x2a,   26 /* Public | MethodCloned */,
      16,    0,  120,    2, 0x08,   27 /* Private */,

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

 // slots: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Double,   15,
    QMetaType::Void,
    QMetaType::Void,

 // properties: name, type, flags
      17, QMetaType::Double, 0x00015103, uint(0), 0,
      18, QMetaType::Double, 0x00015103, uint(1), 0,
      19, QMetaType::Double, 0x00015103, uint(2), 0,
      20, QMetaType::Double, 0x00015103, uint(3), 0,
      21, QMetaType::Double, 0x00015103, uint(4), 0,
      22, QMetaType::Double, 0x00015103, uint(5), 0,
      23, QMetaType::Double, 0x00015001, uint(6), 0,
      24, QMetaType::Double, 0x00015001, uint(7), 0,
      25, QMetaType::Double, 0x00015001, uint(7), 0,
      26, QMetaType::Double, 0x00015001, uint(7), 0,
      27, QMetaType::Bool, 0x00015001, uint(8), 0,

       0        // eod
};

Q_CONSTINIT const QMetaObject SpringSimulation::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_meta_stringdata_CLASSSpringSimulationENDCLASS.offsetsAndSizes,
    qt_meta_data_CLASSSpringSimulationENDCLASS,
    qt_static_metacall,
    nullptr,
    qt_incomplete_metaTypeArray<qt_meta_stringdata_CLASSSpringSimulationENDCLASS_t,
        // property 'mass'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'stiffness'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'damping'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'gravity'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'restLength'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'position'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'velocity'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'springForce'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'weightForce'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'dampingForce'
        QtPrivate::TypeAndForceComplete<double, std::true_type>,
        // property 'running'
        QtPrivate::TypeAndForceComplete<bool, std::true_type>,
        // Q_OBJECT / Q_GADGET
        QtPrivate::TypeAndForceComplete<SpringSimulation, std::true_type>,
        // method 'massChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'stiffnessChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'dampingChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'gravityChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'restLengthChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'positionChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'velocityChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'forcesChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'runningChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'start'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'stop'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'reset'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'impulse'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<double, std::false_type>,
        // method 'impulse'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'updateSimulation'
        QtPrivate::TypeAndForceComplete<void, std::false_type>
    >,
    nullptr
} };

void SpringSimulation::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<SpringSimulation *>(_o);
        (void)_t;
        switch (_id) {
        case 0: _t->massChanged(); break;
        case 1: _t->stiffnessChanged(); break;
        case 2: _t->dampingChanged(); break;
        case 3: _t->gravityChanged(); break;
        case 4: _t->restLengthChanged(); break;
        case 5: _t->positionChanged(); break;
        case 6: _t->velocityChanged(); break;
        case 7: _t->forcesChanged(); break;
        case 8: _t->runningChanged(); break;
        case 9: _t->start(); break;
        case 10: _t->stop(); break;
        case 11: _t->reset(); break;
        case 12: _t->impulse((*reinterpret_cast< std::add_pointer_t<double>>(_a[1]))); break;
        case 13: _t->impulse(); break;
        case 14: _t->updateSimulation(); break;
        default: ;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (SpringSimulation::*)();
            if (_t _q_method = &SpringSimulation::massChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (SpringSimulation::*)();
            if (_t _q_method = &SpringSimulation::stiffnessChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (SpringSimulation::*)();
            if (_t _q_method = &SpringSimulation::dampingChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 2;
                return;
            }
        }
        {
            using _t = void (SpringSimulation::*)();
            if (_t _q_method = &SpringSimulation::gravityChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 3;
                return;
            }
        }
        {
            using _t = void (SpringSimulation::*)();
            if (_t _q_method = &SpringSimulation::restLengthChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 4;
                return;
            }
        }
        {
            using _t = void (SpringSimulation::*)();
            if (_t _q_method = &SpringSimulation::positionChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 5;
                return;
            }
        }
        {
            using _t = void (SpringSimulation::*)();
            if (_t _q_method = &SpringSimulation::velocityChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 6;
                return;
            }
        }
        {
            using _t = void (SpringSimulation::*)();
            if (_t _q_method = &SpringSimulation::forcesChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 7;
                return;
            }
        }
        {
            using _t = void (SpringSimulation::*)();
            if (_t _q_method = &SpringSimulation::runningChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 8;
                return;
            }
        }
    } else if (_c == QMetaObject::ReadProperty) {
        auto *_t = static_cast<SpringSimulation *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast< double*>(_v) = _t->mass(); break;
        case 1: *reinterpret_cast< double*>(_v) = _t->stiffness(); break;
        case 2: *reinterpret_cast< double*>(_v) = _t->damping(); break;
        case 3: *reinterpret_cast< double*>(_v) = _t->gravity(); break;
        case 4: *reinterpret_cast< double*>(_v) = _t->restLength(); break;
        case 5: *reinterpret_cast< double*>(_v) = _t->position(); break;
        case 6: *reinterpret_cast< double*>(_v) = _t->velocity(); break;
        case 7: *reinterpret_cast< double*>(_v) = _t->springForce(); break;
        case 8: *reinterpret_cast< double*>(_v) = _t->weightForce(); break;
        case 9: *reinterpret_cast< double*>(_v) = _t->dampingForce(); break;
        case 10: *reinterpret_cast< bool*>(_v) = _t->running(); break;
        default: break;
        }
    } else if (_c == QMetaObject::WriteProperty) {
        auto *_t = static_cast<SpringSimulation *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 0: _t->setMass(*reinterpret_cast< double*>(_v)); break;
        case 1: _t->setStiffness(*reinterpret_cast< double*>(_v)); break;
        case 2: _t->setDamping(*reinterpret_cast< double*>(_v)); break;
        case 3: _t->setGravity(*reinterpret_cast< double*>(_v)); break;
        case 4: _t->setRestLength(*reinterpret_cast< double*>(_v)); break;
        case 5: _t->setPosition(*reinterpret_cast< double*>(_v)); break;
        default: break;
        }
    } else if (_c == QMetaObject::ResetProperty) {
    } else if (_c == QMetaObject::BindableProperty) {
    }
}

const QMetaObject *SpringSimulation::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *SpringSimulation::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_CLASSSpringSimulationENDCLASS.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int SpringSimulation::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 15)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 15;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 15)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 15;
    }else if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 11;
    }
    return _id;
}

// SIGNAL 0
void SpringSimulation::massChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void SpringSimulation::stiffnessChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void SpringSimulation::dampingChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void SpringSimulation::gravityChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void SpringSimulation::restLengthChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void SpringSimulation::positionChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 5, nullptr);
}

// SIGNAL 6
void SpringSimulation::velocityChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 6, nullptr);
}

// SIGNAL 7
void SpringSimulation::forcesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 7, nullptr);
}

// SIGNAL 8
void SpringSimulation::runningChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 8, nullptr);
}
QT_WARNING_POP
