# Política de privacidad de KeepSift

[English](en.md) · [Tiếng Việt](vi.md) · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md) · [日本語](ja.md) · [한국어](ko.md) · **Español** · [Français](fr.md) · [Deutsch](de.md) · [Português](pt.md) · [Русский](ru.md) · [العربية](ar.md) · [हिन्दी](hi.md) · [Bahasa Indonesia](id.md) · [ไทย](th.md) · [Bahasa Melayu](ms.md) · [Italiano](it.md) · [Türkçe](tr.md) · [Polski](pl.md) · [Nederlands](nl.md)

Última actualización: 9 de diciembre de 2026

KeepSift es una app para Android que muestra qué ocupa el almacenamiento de tu teléfono, encuentra fotos duplicadas y similares y te ayuda a liberar espacio. Esta política explica qué datos trata la app, qué sale de tu teléfono y qué opciones tienes. Esta es una traducción de la [versión en inglés](en.md). Si hay diferencias, prevalece la versión en inglés.

## Resumen

- Tus fotos, vídeos, archivos de audio y sus hashes se analizan en tu teléfono y nunca se suben a ningún sitio.
- No hay cuenta ni inicio de sesión. No tenemos servidores propios.
- Los datos solo salen de tu teléfono a través de servicios de Google: los anuncios de la versión gratuita, las compras en Google Play y, solo si activas «Enviar datos anónimos», las estadísticas de uso y los informes de fallos.
- Puedes desactivar «Enviar datos anónimos» en cualquier momento en Ajustes, y cambiar tus opciones de anuncios en Ajustes › «Opciones de privacidad de anuncios», cuando aparezca.

## 1. Quiénes somos

KeepSift lo publica Xocami Studio, nombre comercial de Lê Viết Hùng, desarrollador individual con sede en Vietnam. Lê Viết Hùng es el responsable del tratamiento de los datos personales descritos en esta política («nosotros»).

Contacto: [support@xocami.com](mailto:support@xocami.com)

## 2. Datos que se quedan en tu teléfono

### 2.1 Permisos

- **Fotos y vídeos.** Necesario para medir el espacio que ocupan, listar los vídeos por tamaño y encontrar fotos duplicadas y similares. En Android 14 y posteriores puedes permitir solo las fotos que elijas; la app trabaja entonces solo con esas. En Android 11 y 12 la app pide en su lugar acceso al almacenamiento, que usa solo para archivos multimedia.
- **Audio.** Se pide solo cuando abres la categoría Audio.
- **Notificaciones.** Se pide solo cuando tocas el botón de la pantalla de análisis, para mostrar el progreso del análisis.
- **Ubicación de las fotos.** Se pide solo cuando abres la pantalla de compresión de fotos. La app la usa únicamente para copiar el lugar donde se tomó una foto de la foto original a su copia comprimida. La ubicación se queda en tu teléfono y nunca se envía a ningún sitio. Es opcional: si la rechazas, las copias comprimidas no tienen ubicación y la compresión sigue funcionando.

La app lee archivos solo a través de la biblioteca multimedia de Android (MediaStore). No pide acceso a todos los archivos, a la ubicación de tu dispositivo, a tus contactos ni a tus cuentas.

### 2.2 Qué guarda la app en tu teléfono

- Un índice de tu contenido multimedia: el ID en la biblioteca multimedia, el tipo, el tamaño, el ancho y el alto, las fechas, el nombre del álbum y de la carpeta, y si un elemento es favorito o una captura de pantalla.
- Hashes de las fotos (sumas de comprobación SHA-1 y hashes perceptuales), con valores de nitidez y brillo, que se usan para encontrar fotos duplicadas y similares.
- Grupos de fotos duplicadas, la foto que se sugiere conservar y el motivo de la sugerencia.
- Historial de limpieza: fecha, acción, número de elementos y tamaño.
- Registros de compresión: de qué foto original procede cada copia comprimida, para que la app no sugiera una foto original y su copia como duplicadas y pueda ofrecerte mover los originales a la papelera. Las copias comprimidas son fotos normales guardadas en `Pictures/KeepSift/`; desinstalar la app no las elimina.
- Ajustes: si has visto la pantalla de bienvenida, el interruptor «Enviar datos anónimos», si KeepSift Pro está desbloqueado, el idioma que has elegido y las opciones de consentimiento que guarda el formulario de consentimiento de Google.

Nada de esto se nos envía a nosotros ni a nadie más. El índice, los hashes, los grupos y el historial de limpieza se excluyen de la copia de seguridad de Android. Si la copia de seguridad está activada en tu dispositivo, Android puede guardar una copia de los ajustes en tu cuenta de Google según las condiciones de Google.

### 2.3 Eliminar archivos

«Mover a la papelera» mueve los archivos a la papelera del sistema Android, que los conserva hasta 30 días; allí siguen ocupando espacio. «Eliminar definitivamente» elimina los archivos de forma permanente. Ambas acciones necesitan tu confirmación en un cuadro de diálogo de Android.

Si desinstalas la app o borras su almacenamiento en los ajustes de Android, se eliminan todos los datos que la app guarda en tu teléfono. No se eliminan tus fotos, vídeos ni archivos de audio.

## 3. Datos que salen de tu teléfono

### 3.1 Anuncios en la versión gratuita (Google AdMob)

La versión gratuita muestra anuncios de banner en algunas pantallas, como los resultados del análisis, y como máximo un anuncio a pantalla completa por sesión después de que termines una limpieza. Los anuncios nunca aparecen mientras se ejecuta un análisis o una limpieza. Con KeepSift Pro la app no carga anuncios.

Para mostrar anuncios, Google AdMob recoge datos de tu dispositivo: la dirección IP (a partir de la cual se puede deducir una ubicación aproximada), el ID de publicidad y el ID de conjunto de apps, las interacciones con los anuncios y los datos de diagnóstico y de fallos del software de anuncios. Google usa estos datos para mostrar y medir anuncios, para prevenir el fraude y, si lo permites, para personalizar los anuncios. Google actúa como responsable independiente del tratamiento de estos datos. Consulta [cómo usa Google la información de las apps que utilizan sus servicios](https://policies.google.com/technologies/partner-sites).

Tus opciones:

- **Espacio Económico Europeo, Reino Unido y Suiza.** El formulario de consentimiento de Google te pide que elijas antes de que los anuncios usen tus datos. Si no das tu consentimiento, Google puede mostrar anuncios limitados o no personalizados. Puedes cambiar tu elección en Ajustes › «Opciones de privacidad de anuncios».
- **Estados de EE. UU. con leyes de privacidad.** El formulario de Google te permite oponerte a la «venta» (sale) o al «uso compartido» (sharing) de tus datos para anuncios personalizados. Ábrelo en Ajustes › «Opciones de privacidad de anuncios».
- **En todas partes.** En los ajustes de Android de tu teléfono puedes eliminar o restablecer tu ID de publicidad, lo que detiene la personalización de anuncios basada en él.

La app inicia el servicio de anuncios solo después de comprobar el estado de tu consentimiento.

### 3.2 Compras (Google Play)

KeepSift Pro se vende a través de Google Play. Google procesa el pago y los datos de tu cuenta de Google conforme a la [Política de Privacidad de Google](https://policies.google.com/privacy); nunca recibimos los datos de tu tarjeta de pago. La app pregunta a Google Play en tu teléfono si tienes Pro y guarda la respuesta en el teléfono. Google nos da información limitada del pedido, como el número de pedido, la fecha, el precio y el país, que usamos solo para gestionar reembolsos y llevar la contabilidad.

### 3.3 Estadísticas de uso e informes de fallos (Google Firebase), solo si los activas

El interruptor «Enviar datos anónimos» está desactivado de forma predeterminada. Puedes activarlo o desactivarlo en la pantalla de bienvenida y en Ajustes. Mientras está desactivado, la app no envía estadísticas de uso ni informes de fallos.

Mientras está activado, la app envía:

- **Eventos de uso (Google Analytics for Firebase):** análisis iniciado y terminado (con número de elementos y duración por rangos), número de grupos de duplicados encontrados (por rangos), tamaño de una selección (por rangos), limpieza confirmada (acción y número de elementos por rangos), restauración desde la papelera, fotos comprimidas (nivel de compresión, número de copias y proporción de espacio ahorrado, por rangos), pantalla de KeepSift Pro abierta (desde dónde), compra completada, anuncio mostrado (tipo) y el idioma de la app. Analytics también registra eventos automáticos, como la primera apertura, el comienzo de una sesión, la actualización de la app, la compra en la app y el tiempo de interacción, con el modelo del dispositivo, la versión de Android, la versión de la app y el país o la región.
- **Informes de fallos (Firebase Crashlytics):** qué falló en el código, el modelo del dispositivo, la versión de Android, la versión de la app, la memoria y el almacenamiento libres, y la hora del fallo.

Ambos servicios usan ID aleatorios creados para cada instalación de la app. Los datos no están vinculados a tu nombre ni a tu dirección de correo electrónico, pero, debido a estos ID, son datos seudonimizados y no totalmente anónimos. La app nunca envía nombres de archivo, rutas de carpetas, fotos, hashes, la ubicación ni tu ID de publicidad a través de estos servicios.

Google trata estos datos como nuestro proveedor de servicios. Hemos desactivado los ajustes de Google Analytics que permitirían a Google usar los datos para sus propios fines, y hemos desactivado Google signals. Al desactivar el interruptor, el envío se detiene desde ese momento.

### 3.4 Correos electrónicos que nos envías

Si nos escribes un correo electrónico, por ejemplo con «Informar de un error de traducción» (que rellena el idioma y la versión de la app), recibimos tu dirección de correo electrónico y lo que escribes. Lo usamos solo para responderte y solucionar problemas.

## 4. Bases jurídicas (Espacio Económico Europeo, Reino Unido y Suiza)

- **Consentimiento:** estadísticas de uso e informes de fallos; anuncios personalizados y almacenamiento o lectura de datos de anuncios en tu dispositivo, a través del formulario de consentimiento de Google. Puedes retirar tu consentimiento en cualquier momento, como se describe más arriba.
- **Intereses legítimos:** mostrar anuncios limitados o no personalizados para financiar la versión gratuita, prevenir el fraude publicitario y responder a tus correos electrónicos.
- **Contrato:** vender KeepSift Pro y restaurar tu compra.
- **Obligación legal:** llevar la contabilidad de las compras.

## 5. Quién recibe los datos

No vendemos tus datos a cambio de dinero. Los datos solo salen de tu teléfono hacia Google, para los fines del apartado 3: Google AdMob y Google Play como responsables independientes del tratamiento, y Google Firebase como nuestro proveedor de servicios. Podemos comunicar datos si la ley lo exige.

## 6. Transferencias internacionales

Google trata los datos en servidores de Estados Unidos y de otros países. Cuando la ley lo exige, estas transferencias se basan en garantías como las cláusulas contractuales tipo. Los correos electrónicos que nos envías se tratan en Vietnam.

## 7. Cuánto tiempo se conservan los datos

| Datos | Se conservan |
|---|---|
| Datos en tu teléfono (apartado 2) | Hasta que los elimines, borres el almacenamiento de la app o desinstales la app |
| Eventos de uso (Analytics) | 2 meses; los informes resumidos sin ID pueden conservarse más tiempo |
| Informes de fallos (Crashlytics) | 90 días |
| Datos de anuncios (AdMob) | Según las políticas de Google |
| Información del pedido | El tiempo que exija la normativa contable y fiscal |
| Correos electrónicos | El tiempo necesario para atender tu solicitud |

## 8. Tus derechos

Según dónde vivas, puedes tener derecho a acceder a tus datos personales, rectificarlos o suprimirlos, a limitar su tratamiento u oponerte a él, a la portabilidad de los datos y a retirar tu consentimiento. Para ejercerlos, escríbenos un correo electrónico.

Como la app no tiene cuenta, apenas tenemos datos que te identifiquen, y es posible que no podamos encontrar los datos relacionados contigo en los servicios de Google. Los controles que funcionan al instante están en tu teléfono: el interruptor «Enviar datos anónimos», «Opciones de privacidad de anuncios», los ajustes del ID de publicidad de Android y la desinstalación de la app.

Respondemos en el plazo que establezca la ley aplicable.

### Espacio Económico Europeo, Reino Unido y Suiza

También tienes derecho a presentar una reclamación ante tu autoridad de protección de datos.

### Estados de EE. UU. con leyes de privacidad

Los residentes de California y de otros estados con leyes de privacidad pueden tener derecho a saber qué información personal se recoge, a eliminarla y corregirla, y a oponerse a su «venta», a su «uso compartido» o a su uso para publicidad dirigida (targeted advertising). No vendemos información personal a cambio de dinero, pero los anuncios personalizados de la versión gratuita pueden considerarse «venta», «uso compartido» o publicidad dirigida según estas leyes. Para oponerte, usa Ajustes › «Opciones de privacidad de anuncios», cuando aparezca, o elimina tu ID de publicidad en los ajustes de Android. No te trataremos de forma diferente por ejercer estos derechos. Puedes recurrir a un agente autorizado.

En los últimos 12 meses, las categorías de información personal recogidas a través de la app han sido: identificadores (ID de publicidad, ID de conjunto de apps, ID de instalación, dirección IP); actividad en internet u otra actividad de red (interacciones con la app y con los anuncios); ubicación aproximada (a partir de la dirección IP); e información comercial (compra de KeepSift Pro). Proceden de tu dispositivo y de Google Play, para los fines del apartado 3. No vendemos ni compartimos a sabiendas la información personal de menores de 16 años.

### Vietnam

En virtud de la Ley de Protección de Datos Personales n.º 91/2025/QH15 y del Decreto n.º 356/2025/ND-CP, tienes derecho a ser informado, a dar y retirar tu consentimiento, a acceder a tus datos, rectificarlos y suprimirlos, a limitar el tratamiento y oponerte a él, y a presentar reclamaciones y obtener reparación.

### Otros países

Es posible que tengas derechos según la ley de tu país. Escríbenos y te ayudaremos.

## 9. Menores

KeepSift no está dirigida a niños. No recogemos a sabiendas datos personales de menores de 13 años (de 16 en el Espacio Económico Europeo). Si crees que un menor nos ha enviado datos, escríbenos y los eliminaremos.

## 10. Seguridad

El análisis de las fotos se ejecuta en tu teléfono, dentro del entorno aislado de apps de Android. Los datos que se envían a Google viajan por conexiones cifradas. No tenemos servidores propios que puedan sufrir una brecha de seguridad. Ningún sistema es totalmente seguro, pero reducimos los datos que salen de tu teléfono al mínimo descrito aquí.

## 11. Cambios en esta política

Cuando cambiemos esta política, publicaremos la nueva versión en la misma dirección con una nueva fecha. Si un cambio necesita tu nuevo consentimiento, por ejemplo porque la app empezaría a recoger un nuevo tipo de datos, la app te lo pedirá antes de recogerlos.

## 12. Contacto

Preguntas o solicitudes: [support@xocami.com](mailto:support@xocami.com)

Consulta también las [Condiciones de uso](../terms-of-use/es.md).
