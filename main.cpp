#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QVariant>

#include <Controllers/system.h>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    System m_systemHandler;

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.setInitialProperties({
        {"systemHandler", QVariant::fromValue(static_cast<QObject *>(&m_systemHandler))}
    });
    engine.loadFromModule("QtEX1", "Main");
    return QCoreApplication::exec();
}
