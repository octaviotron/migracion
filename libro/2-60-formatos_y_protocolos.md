# Formatos y Protocolos

El Software Libre acostumbra a usar estándares internacionales para ofrecer compatibilidad. Cuando se migran los servicios, la interoperabilidad no depende de la buena voluntad de un desarrollador, sino de que los formatos y los protocolos estén documentados y públicamente disponibles. Este capítulo cierra el levantamiento: junto al hardware, al software y a los servicios, los formatos y los protocolos completan el inventario del estado actual.

## Formatos de Archivo

Un formato de archivo es la manera en que se organiza y almacena la información en un documento o en un conjunto de datos. Cuando un formato está documentado, cualquier programa puede leerlo y escribirlo sin depender de quien lo inventó.

Los formatos abiertos permiten que los documentos creados en una herramienta se abran en otra. El caso más conocido es ODF (*Open Document Format*), el formato de LibreOffice, que cualquier procesador de texto, hoja de cálculo o presentación libre puede leer. En cambio, un formato privativo no documentado obliga a seguir usando el programa que lo creó: es una de las formas más comunes de dependencia.

A la hora de levantar la información conviene registrar, para cada tipo de archivo que se use en la organización, cuál es su formato y si está documentado:

*  **Documentos de ofimática**: ODF (`.odt`, `.ods`, `.odp`), abierto y documentado, frente a `.doc`, `.xls` o `.ppt`, privativos.
*  **Imágenes**: PNG, SVG y JPEG, documentados, frente a formatos propietarios de editores específicos.
*  **Documentos portables**: PDF (especificación pública) frente a variantes con restricciones.
*  **Audio y video**: Ogg, FLAC y WebM, abiertos, frente a códecs privativos.
*  **Comprimidos**: ZIP, TAR y GZIP, abiertos, frente a formatos de compresión con licencia.

La migración de servicios debe contemplar la conversión de los archivos históricos: a veces el formato nativo puede procesarse directamente y en otras ocasiones hay que pasarlo a un formato intermedio antes de convertirlo, como se indicó en El Software[^cap-8].

## Protocolos

Un protocolo es el conjunto de reglas que dos programas usan para comunicarse. Los servicios de red hablan protocolos; que un protocolo esté documentado es lo que permite sustituir un programa por otro sin cambiar a los demás.

Al levantar la información conviene registrar qué protocolo usa cada servicio, pues de ello depende si su alternativa libre podrá "hablar" con los clientes existentes:

*  **Resolución de nombres**: DNS.
*  **Asignación de direcciones**: DHCP.
*  **Directorio y autenticación**: LDAP y Kerberos.
*  **Correo electrónico**: SMTP (envío) e IMAP o POP3 (recepción).
*  **Web**: HTTP y HTTPS.
*  **Archivos compartidos**: NFS y SMB/CIFS.
*  **Impresión en red**: IPP.
*  **Mensajería instantánea**: XMPP.
*  **Escritorio remoto**: RDP y VNC.

La imposibilidad de abrir un archivo o de comunicarse con un servicio casi siempre se debe a que el formato o el protocolo no están documentados, no a una carencia del Software Libre. Un programa libre que no puede hablar con un servicio privativo no es "incompleto": es que no existe documentación pública para programar esa función, como se explicó en el capítulo Resistencia al Cambio y Motivación[^cap-4].

## Estándares Abiertos

Un estándar abierto es una especificación documentada y pública, publicada por organismos como ISO, IETF o W3C. Usar estándares abiertos es lo que hace posible sustituir un servicio privativo por uno libre sin perder los datos ni la comunicación con el resto de la red.

Un estándar abierto se caracteriza por:

*  **Estar documentado**: su especificación es pública y cualquiera puede leerla.
*  **No tener dueño**: nadie puede prohibir su uso ni cobrar por implementarlo.
*  **Ser estable**: cambia mediante un proceso público y no por decisión de una empresa.

Al preferir estándares abiertos en el levantamiento se garantiza que la migración no quede atada a un único proveedor y que los datos sobrevivan a cualquier cambio de programa.

Con el levantamiento del hardware, del software, de los servicios y de los formatos y protocolos queda completo el inventario del estado actual. Cada elemento levantado —un componente de hardware, un programa, un servicio, un formato o un protocolo— será un criterio o sub-criterio de las tablas de evaluación que se construyen en la parte siguiente[^parte-3], al armar el plan.


______________

[^cap-8]: ver el capítulo 8 — El Software: Levantamiento y Clasificación
[^cap-4]: ver el capítulo 4 — Resistencia al Cambio y Motivación
[^parte-3]: ver la Parte 3 — Armar el Plan
