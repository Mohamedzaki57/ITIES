#ifndef TEMPRETURE_H
#define TEMPRETURE_H

#include <QObject>
#include <QQmlEngine>
 #include <QTextStream>
#include <QString>
#include<QFile>
#include <sensormanger.h>
class Tempreture : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON
    Q_PROPERTY(QString tempretureValue WRITE setTempretureValue NOTIFY tempretureValueChanged FINAL)
public:
    explicit Tempreture(QObject *parent = nullptr);
    void setTempretureValue(QString  );

signals:
};

#endif // TEMPRETURE_H
