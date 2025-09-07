#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QSettings>
#include <QWindow>


int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    const QUrl url(u"qrc:/qt/qml/MyThings/Main.qml"_qs);

    engine.load(url);

    if (engine.rootObjects().isEmpty())
        return -1;

    QObject *root = engine.rootObjects().first();
    QWindow *window = qobject_cast<QWindow*>(root);
    if (!window) {
        qWarning("Root object is not a QWindow!");
        return -1;
    }

    // Settings object
    QSettings settings("MyCompany", "MyThings");

    // Restore geometry if available
    if (settings.contains("pos") && settings.contains("size")) {
        window->setPosition(settings.value("pos").toPoint());
        window->resize(settings.value("size").toSize());
    }

    // Save geometry on close
    QObject::connect(window, &QWindow::xChanged, [window, &settings]() {
        settings.setValue("pos", window->position());
        settings.setValue("size", window->size());
    });
    QObject::connect(window, &QWindow::yChanged, [window, &settings]() {
        settings.setValue("pos", window->position());
        settings.setValue("size", window->size());
    });

    return app.exec();
}
