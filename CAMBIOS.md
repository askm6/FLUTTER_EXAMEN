# Documentación de Cambios - Examen Flutter DAM2 2025-26

## Resumen Ejecutivo
Este documento detalla los cambios realizados en la aplicación Flutter para cumplir con los requisitos del examen. Los cambios incluyen la creación de la pantalla de inicio, implementación de un sistema de navegación por rutas, paso de parámetros entre pantallas y mejora del listado de tareas.

---

## 1. Creación de home_page.dart (4 puntos)

### Ubicación
`lib/screens/home_page.dart`

### Descripción de cambios
Se creó una nueva pantalla de inicio que replica el diseño del mockup proporcionado, con los siguientes elementos:

#### Estructura de Layout
- **Widget principal**: `Scaffold` con `AppBar` personalizado
- **Contenedor**: `SingleChildScrollView` para permitir desplazamiento si es necesario
- **Estructura jerárquica**: 
  - `Column` principal (eje vertical) que organiza todos los elementos
  - `Row` secundario (eje horizontal) para alinear avatar y textos

#### Componentes específicos

**1. Mensaje de error (ErrorBanner)**
```dart
Container(
  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
  decoration: BoxDecoration(
    color: Colors.red.shade100,
    border: Border(bottom: BorderSide(color: Colors.red.shade700, width: 3)),
  ),
  child: Text('HandshakeException: connection terminated during handshake')
)
```
- **Justificación**: Reproduce el banner de error del mockup
- **Implementación**: Uso de `Container` con `decoration` para estilo personalizado

**2. Sección de Perfil (Avatar + Textos)**
```dart
Row(
  mainAxisAlignment: MainAxisAlignment.start,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    CircleAvatar(),  // Avatar circular
    SizedBox(width: 24),
    Column(
      children: [Text('Texto 1'), Text('Texto 2')]
    )
  ]
)
```
- **Justificación**: Alinea horizontalmente el avatar con los textos
- **Alineación utilizada**:
  - `mainAxisAlignment: MainAxisAlignment.start` - Los elementos se alinean al inicio (izquierda)
  - `crossAxisAlignment: CrossAxisAlignment.center` - Centrado verticalmente

**3. Botón de Navegación**
```dart
ElevatedButton(
  onPressed: () => Navigator.pushNamed(context, '/list'),
  child: Text('Listado de tareas')
)
```
- **Justificación**: Permite acceder a la pantalla de listado de tareas
- **Estilo**: Botón redondeado (borderRadius: 24) con fondo azul

#### Estilos de Texto Aplicados
- **Título**: `fontWeight: FontWeight.bold`, `fontSize: 16`
- **Subtítulo**: `color: Colors.grey.shade600`, `fontSize: 14`
- **Botón**: Color blanco, `fontSize: 16`, peso medio

---

## 2. Sistema de Navegación y Rutas (3 puntos)

### Ubicación
`lib/routes.dart`

### Errores encontrados y corregidos

#### Error 1: Importaciones incompletas
```dart
// ❌ ANTES
import 'screens/list_page.dart';

// ✅ DESPUÉS
import 'screens/home_page.dart';
import 'screens/list_page.dart';
import 'screens/detail_page.dart';
```
**Justificación**: Se necesitaban todas las pantallas para configurar las rutas correctamente.

#### Error 2: Ruta home mal configurada
```dart
// ❌ ANTES
static const String home = '/home';
static Map<String, WidgetBuilder> get routes => {
  home: (_) => const ListPage(),  // ❌ Ruta incorrecta
};

// ✅ DESPUÉS
static const String home = '/home';
static Map<String, WidgetBuilder> get routes => {
  home: (_) => const HomePage(),  // ✅ Correcto
};
```
**Justificación**: La ruta `/home` debe llevar a `HomePage`, no a `ListPage`.

#### Error 3: Falta la ruta /list
```dart
// ❌ ANTES - No existía esta ruta
// ✅ DESPUÉS
static const String list = '/list';
list: (_) => const ListPage(),
```
**Justificación**: Necesaria para navegar desde home al listado de tareas.

#### Error 4: Manejo de parámetros en DetailPage
```dart
// ✅ DESPUÉS
static const String detail = '/detail';
detail: (context) {
  final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
  return DetailPage(
    index: args?['index'] ?? 0,
    text: args?['text'] ?? '',
  );
},
```
**Justificación**: Permite pasar parámetros dinámicos a la pantalla de detalle usando `ModalRoute.of(context)`.

---

## 3. Actualización de main.dart

### Ubicación
`lib/main.dart`

### Cambios realizados

#### Antes
```dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Examen Flutter',
      theme: ThemeData(...),
      // ❌ Sin configuración de rutas
    );
  }
}
```

#### Después
```dart
import 'routes.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Examen Flutter',
      theme: ThemeData(...),
      initialRoute: AppRoutes.home,  // ✅ Define la pantalla inicial
      routes: AppRoutes.routes,      // ✅ Carga todas las rutas
    );
  }
}
```

**Justificación**: 
- `initialRoute: AppRoutes.home` - Asegura que la app inicie en la pantalla de inicio
- `routes: AppRoutes.routes` - Integra el sistema de rutas centralizado en `AppRoutes`

---

## 4. Corrección de detail_page.dart (1 punto)

### Ubicación
`lib/screens/detail_page.dart`

### Errores encontrados y corregidos

#### Error 1: Constructor no acepta parámetros
```dart
// ❌ ANTES
final int index;
final String text;
const DetailPage();  // No tiene parámetros

// ✅ DESPUÉS
final int index;
final String text;
const DetailPage({
  required this.index,
  required this.text,
});
```
**Justificación**: Es necesario que el constructor acepte los parámetros `index` y `text` para recibirlos desde `ListPage`.

#### Error 2: No utiliza los parámetros
```dart
// ❌ ANTES
body: Center(
  child: Text('Elemento:???'),  // No muestra los datos
)

// ✅ DESPUÉS
body: Center(
  child: Column(
    children: [
      CircleAvatar(
        radius: 50,
        child: Text('$index'),
      ),
      Text('Tarea: $text'),
      Text('Índice: $index'),
    ],
  ),
)
```
**Justificación**: Ahora muestra correctamente el nombre de la tarea y su índice, cumpliendo el requisito.

---

## 5. Mejora de list_page.dart (3 puntos)

### Ubicación
`lib/screens/list_page.dart`

### Cambios realizados

#### Error 1: Navegación incorrecta
```dart
// ❌ ANTES
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => Home(),  // ❌ Home no existe
    ),
  );
}

// ✅ DESPUÉS
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => DetailPage(
        index: index,
        text: _items[index],
      ),
    ),
  );
}
```
**Justificación**: 
- Navega a `DetailPage` (no a una clase inexistente `Home`)
- Pasa los parámetros requeridos: índice y texto de la tarea

#### Requisitos de listado implementados

**1. Mostrar índice de cada elemento**
```dart
leading: CircleAvatar(child: Text('$index'))
title: Text('Elemento $index: ${_items[index]}')
```
✅ El índice se muestra tanto en el avatar como en el título

**2. Separación visual entre elementos**
```dart
ListView.separated(
  separatorBuilder: (_, __) => const Divider(height: 1),
  ...
)
```
✅ Usa `Divider` para separar visualmente cada elemento

**3. Mensaje cuando la lista está vacía**
```dart
_items.isEmpty
  ? const Center(
      child: Text(
        'No hay tareas disponibles',
        style: TextStyle(fontSize: 18, color: Colors.grey),
      ),
    )
  : ListView.separated(...)
```
✅ Muestra un mensaje centrado cuando `_items` está vacía

**4. Navegación al seleccionar un elemento**
```dart
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => DetailPage(
        index: index,
        text: _items[index],
      ),
    ),
  );
}
```
✅ Al hacer tap, navega a la pantalla de detalle

---

## Flujo de Navegación Resultante

```
HOME PAGE (/home)
    ↓
    [Listado de tareas]
    ↓
LIST PAGE (/list)
    ├─ [Elemento 0: Tarea A]
    ├─ [Elemento 1: Tarea B]
    └─ [Elemento 2: Tarea C]
    ↓ (al hacer tap en un elemento)
DETAIL PAGE (/detail)
    └─ Muestra: "Tarea: Tarea X" e "Índice: X"
```

---

## Widgets Utilizados y Justificación

| Widget | Uso | Justificación |
|--------|-----|---------------|
| `Scaffold` | Estructura base de pantallas | Proporciona AppBar, body y FAB |
| `Column` | Alineación vertical | Organiza elementos en eje Y |
| `Row` | Alineación horizontal | Alinea avatar y textos lado a lado |
| `ListView.separated` | Listar elementos con separadores | Eficiente para listas dinámicas |
| `CircleAvatar` | Avatar circular | Muestra índice en forma visual |
| `ElevatedButton` | Botón de acción | Navegación a pantalla de tareas |
| `Container` | Elemento contenedor personalizable | Crea banner de error con estilos custom |
| `Divider` | Línea separadora | Separación visual entre elementos |
| `SingleChildScrollView` | Desplazamiento | Permite scroll si el contenido excede pantalla |

---

## Requisitos Cumplidos

### ✅ 1. HomePage - Interfaz según mockup (4 puntos)
- [x] Columnas y filas para organizar elementos
- [x] Widgets de texto con diferentes estilos
- [x] Widget de imagen/avatar para el logo
- [x] Uso correcto de mainAxisAlignment y crossAxisAlignment

### ✅ 2. Sistema de navegación (3 puntos)
- [x] Rutas centralizadas en routes.dart
- [x] AppRoutes como clase organizadora
- [x] Errores identificados y corregidos

### ✅ 3. Paso de parámetros (1 punto)
- [x] DetailPage recibe index y text
- [x] Parámetros mostrados en la pantalla

### ✅ 4. Pantalla de listado (3 puntos)
- [x] Muestra índice de cada elemento
- [x] Separación visual con Divider
- [x] Mensaje cuando lista está vacía
- [x] Navegación a pantalla de detalle

**Total: 11 puntos**

---

## Conclusión

Se han implementado correctamente todos los requisitos del examen. El código es mantenible, utiliza buenas prácticas de Flutter (separación de rutas, paso de parámetros, estructura clara) y cumple con los criterios especificados.
