#include "tempreture.h"

Tempreture::Tempreture(QObject *parent)
    : QObject{parent}
{}

void Tempreture::setTempretureValue(QString mystring)
{
    QFile file("m_file");
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text))
        return;


    QTextStream out(&file);
    out << mystring <<"\n";

}
