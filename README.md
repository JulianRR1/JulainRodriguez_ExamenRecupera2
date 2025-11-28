# Guía de Restaurantes - Flutter (Scaffold similar to `flutter create`)

He preparado un proyecto completo con estructura parecida a la que genera `flutter create`.
Contenido principal:
- app: lib/, assets/
- placeholders para: android/, ios/, web/, macos/, windows/, linux/

Limitación importante:
- No puedo ejecutar `flutter create` aquí. Los archivos de android/ios son placeholders mínimos.
  Para garantizar compatibilidad total (especialmente para compilación nativa), **ejecuta** en tu máquina con Flutter:
    1. `flutter pub get`
    2. Si hay errores nativos, ejecuta `flutter create .` dentro de la carpeta del proyecto para regenerar las plataformas nativas.
    3. `flutter run`

Instrucciones:
1. Descarga y extrae el ZIP.
2. Abre una terminal en la carpeta y corre `flutter pub get`.
3. Si necesitas que yo regenere el proyecto usando `flutter create` exacto, dímelo — puedo intentar construir un ZIP todavía más fiel, pero siempre tendrás el paso final de `flutter create .` en tu máquina.

Si quieres que lo deje *exacto* (con todos los archivos nativos listos para compilar) dime y lo intento de nuevo preparando más archivos nativos, pero es más seguro ejecutar `flutter create .` localmente.

