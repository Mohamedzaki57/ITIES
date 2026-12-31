#include "sensormanger.h"

Sensormanger::Sensormanger(QObject *parent)
    : QObject{parent}
{}

QString Sensormanger::getTempreture()
{
    QFile file("m_file");
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text));



    QTextStream ine(&file);

    Tempreture=ine.readLine();
}
