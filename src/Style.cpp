#include "Style.h"

#include <QFont>
#include <QFontDatabase>
#include <QGuiApplication>

void SanarStyle::init()
{
    QFontDatabase::addApplicationFont(":/sanar/style/fonts/MaterialSymbolsRounded.ttf");
    QFontDatabase::addApplicationFont(":/sanar/style/fonts/MaterialSymbolsRoundedFilled.ttf");
    const int textFont = QFontDatabase::addApplicationFont(":/sanar/style/fonts/RobotoFlex.ttf");
    QGuiApplication::setFont(QFont(QFontDatabase::applicationFontFamilies(textFont).value(0)));
}
