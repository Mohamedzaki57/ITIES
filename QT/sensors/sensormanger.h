#ifndef SENSORMANGER_H
#define SENSORMANGER_H

#include <QObject>
#include <QQmlEngine>
#include <QString>
 #include <QTextStream>
#include <QFile>

class Sensormanger : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(QString Tempreture READ getTempreture WRITE setGetTempreture NOTIFY getTempretureChanged FINAL)
public:
    explicit Sensormanger(QObject *parent = nullptr);
    QString getTempreture(void);

signals:
    QString getTempretureChanged();

};

#endif // SENSORMANGER_H
