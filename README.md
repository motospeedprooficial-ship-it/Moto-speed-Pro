# Sistema de Gestión de Taller

Este proyecto es un **sistema completo de gestión de taller** con POS de refacciones, control de órdenes, inventario, clientes, vehículos, usuarios/roles y reportes. Fue desarrollado con **Python + Flask + SQLAlchemy** y pensado como **web app** para administración centralizada del taller.

---

## Funcionalidades principales

### 1. POS de refacciones
- Registrar ventas de refacciones.  
- Stock automático descontado al vender.  
- Cálculo de total por venta.  

### 2. Gestión de Clientes
- Crear, editar, eliminar clientes.  
- Información de contacto y vehículos asociados.  

### 3. Gestión de Vehículos
- Registrar vehículos por cliente.  
- Asociar órdenes de taller y ventas.  

### 4. Órdenes de Taller
- Crear, editar y cerrar órdenes.  
- Registrar mano de obra y refacciones usadas.  
- Cálculo automático de costo total.  

### 5. Inventario de Refacciones
- Alta, baja y modificación de productos.  
- Ajuste manual de stock (entradas y salidas).  
- Integración automática con el POS.  

### 6. Reportes
- Reportes de órdenes en HTML y PDF.  
- Estadísticas: total de órdenes, estado, monto facturado.  

### 7. Usuarios y Roles
- Roles: Administrador, Mecánico, Cajero.  
- Control de acceso a módulos según rol.  

### 8. Dashboard central
- Panel de control con accesos a todos los módulos.  
- Vista según rol del usuario.  

---

## Requisitos
- Python 3.10+  
- Flask  
- SQLAlchemy  
- Flask-Login  
- ReportLab (para PDF)  
- Bootstrap (opcional para frontend)

Instalar dependencias:

```bash
pip install -r requirements.txt
