/****************************************************************************
** Generated QML type registration code
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include <QtQml/qqml.h>
#include <QtQml/qqmlmoduleregistration.h>

#if __has_include(<sensormanger.h>)
#  include <sensormanger.h>
#endif
#if __has_include(<tempreture.h>)
#  include <tempreture.h>
#endif


#if !defined(QT_STATIC)
#define Q_QMLTYPE_EXPORT Q_DECL_EXPORT
#else
#define Q_QMLTYPE_EXPORT
#endif
Q_QMLTYPE_EXPORT void qml_register_types_sensors()
{
    qmlRegisterModule("sensors", 254, 0);
    QT_WARNING_PUSH QT_WARNING_DISABLE_DEPRECATED
    qmlRegisterTypesAndRevisions<Sensormanger>("sensors", 254);
    qmlRegisterTypesAndRevisions<Tempreture>("sensors", 254);
    QT_WARNING_POP
    qmlRegisterModule("sensors", 254, 254);
}

static const QQmlModuleRegistration sensorsRegistration("sensors", qml_register_types_sensors);
