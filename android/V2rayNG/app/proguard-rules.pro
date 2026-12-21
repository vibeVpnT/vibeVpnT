# Правила R8 для релизной сборки (isMinifyEnabled = true).
# Каждое правило — про то, что ищется по имени во время работы:
# переименуй это R8, и сломается не сборка, а приложение у людей.

# Номера строк в отчётах о падениях. Сам файл соответствия имён (mapping)
# AGP кладёт в AAB, Google Play разворачивает трассы по нему.
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# --- Gson -------------------------------------------------------------------
# JSON разбирается в наши классы по именам полей: ответы бэкенда
# (MobileBackend, AppUpdater), конфиги серверов, настройки в MMKV, импорт
# и экспорт. Переименованные поля Gson молча оставил бы пустыми.
# Константы enum — тоже поля: по их именам Gson и valueOf() читают
# сохранённые значения.
-keepclassmembers class com.v2ray.ang.** {
    <fields>;
    <init>(...);
}
# Обобщённые типы для Gson (TypeToken) и вложенные классы.
-keepattributes Signature,InnerClasses,EnclosingMethod,*Annotation*
-keep class * extends com.google.gson.reflect.TypeToken

# --- Ядро Xray (libv2ray.aar, gomobile) -------------------------------------
# Go вызывает Java-обёртки по именам классов и методов.
-keep class go.** { *; }
-keep class libv2ray.** { *; }

# --- hev-socks5-tunnel --------------------------------------------------------
# Нативная библиотека регистрирует методы на класс по полному имени
# (compile-hevtun.sh: PKGNAME=com/v2ray/ang/service).
-keep class com.v2ray.ang.service.TProxyService { *; }
-keep class com.v2ray.ang.service.TProxyService$* { *; }

# --- MMKV ---------------------------------------------------------------------
# Нативная часть обращается к Java-классам по именам.
-keep class com.tencent.mmkv.** { *; }
