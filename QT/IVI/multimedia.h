#ifndef MULTIMEDIA_H
#define MULTIMEDIA_H

#include <QObject>
#include <QQmlEngine>

class Multimedia : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    // Q_PROPERTY(bool bluetoothOn READ getBluetoothOn WRITE setBluetoothOn NOTIFY bluetoothOnChanged FINAL)
    // Q_PROPERTY(bool bluetoothConnected READ getBluetoothConnected WRITE setBluetoothConnected NOTIFY bluetoothConnectedChanged FINAL)
    // Q_PROPERTY(bool wifiOn READ getWifiOn WRITE setWifiOn NOTIFY wifiOnChanged FINAL)
    // Q_PROPERTY(int wifiStrength READ getWifiStrength WRITE setWifiStrength NOTIFY wifiStrengthChanged FINAL)
    // Q_PROPERTY(bool volume READ getVolume WRITE setVolume NOTIFY volumeChanged FINAL)
public:
    explicit Multimedia(QObject *parent = nullptr);

signals:
};

#endif // MULTIMEDIA_H
