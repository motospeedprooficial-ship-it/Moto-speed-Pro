# app.py — prototipo TallerPOS
from flask import Flask, render_template, request, redirect, url_for, flash, jsonify
from flask_sqlalchemy import SQLAlchemy
from werkzeug.security import generate_password_hash, check_password_hash
from flask_login import LoginManager, login_user, logout_user, login_required, current_user, UserMixin
from datetime import datetime

app = Flask(__name__)
app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///tallerpos.db'
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
app.config['SECRET_KEY'] = 'cambia_esta_clave_en_produccion'

db = SQLAlchemy(app)
login_manager = LoginManager(app)
login_manager.login_view = 'login'

# ---------- Models ----------
class Role(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(50), unique=True, nullable=False)

class User(UserMixin, db.Model):
    id = db.Column(db.Integer, primary_key=True)
    username = db.Column(db.String(80), unique=True, nullable=False)
    password_hash = db.Column(db.String(128), nullable=False)
    role_id = db.Column(db.Integer, db.ForeignKey('role.id'))
    role = db.relationship('Role')

    def set_password(self, password):
        self.password_hash = generate_password_hash(password)
    def check_password(self, password):
        return check_password_hash(self.password_hash, password)

class Client(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    nombre = db.Column(db.String(200), nullable=False)
    telefono = db.Column(db.String(50))
    email = db.Column(db.String(120))
    direccion = db.Column(db.String(250))

class Vehicle(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    client_id = db.Column(db.Integer, db.ForeignKey('client.id'))
    client = db.relationship('Client', backref='vehicles')
    marca = db.Column(db.String(80))
    modelo = db.Column(db.String(80))
    año = db.Column(db.Integer)
    placa = db.Column(db.String(50))
    nota = db.Column(db.Text)

class Product(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    sku = db.Column(db.String(80), unique=True)
    nombre = db.Column(db.String(200), nullable=False)
    costo = db.Column(db.Float, default=0.0)
    precio = db.Column(db.Float, default=0.0)
    stock = db.Column(db.Integer, default=0)

class ServiceOrder(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    vehicle_id = db.Column(db.Integer, db.ForeignKey('vehicle.id'))
    vehicle = db.relationship('Vehicle')
    client_id = db.Column(db.Integer, db.ForeignKey('client.id'))
    client = db.relationship('Client')
    estado = db.Column(db.String(50), default='abierta')
    fecha_apertura = db.Column(db.DateTime, default=datetime.utcnow)
    fecha_cierre = db.Column(db.DateTime)
    total_mano_obra = db.Column(db.Float, default=0.0)
    total_refacciones = db.Column(db.Float, default=0.0)
    total = db.Column(db.Float, default=0.0)

class ServiceItem(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    service_order_id = db.Column(db.Integer, db.ForeignKey('service_order.id'))
    descripcion = db.Column(db.String(300))
    precio = db.Column(db.Float, default=0.0)

class ServiceProduct(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    service_order_id = db.Column(db.Integer, db.ForeignKey('service_order.id'))
    product_id = db.Column(db.Integer, db.ForeignKey('product.id'))
    cantidad = db.Column(db.Integer, default=1)
    precio_unitario = db.Column(db.Float, default=0.0)
    product = db.relationship('Product')

class Sale(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    fecha = db.Column(db.DateTime, default=datetime.utcnow)
    user_id = db.Column(db.Integer, db.ForeignKey('user.id'))
    total = db.Column(db.Float, default=0.0)

class SaleItem(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    sale_id = db.Column(db.Integer, db.ForeignKey('sale.id'))
    product_id = db.Column(db.Integer, db.ForeignKey('product.id'))
    cantidad = db.Column(db.Integer, default=1)
    precio_unitario = db.Column(db.Float, default=0.0)
    product = db.relationship('Product')

# ---------- Login ----------
@login_manager.user_loader
def load_user(user_id):
    return User.query.get(int(user_id))

@app.route("/usuarios/add", methods=["GET", "POST"])
@login_required
def agregar_usuario():
    if current_user.rol.nombre != "Administrador":
        return "Acceso denegado", 403

    roles = Rol.query.all()
    if request.method == "POST":
        usuario = Usuario(
            nombre=request.form["nombre"],
            email=request.form["email"],
            password=generate_password_hash(request.form["password"]),
            rol_id=request.form["rol_id"]
        )
        db.session.add(usuario)
        db.session.commit()
        return redirect(url_for("listar_usuarios"))

    return render_template("usuarios_form.html", roles=roles)

# ---------- Routes (mínimos) ----------
@app.route('/')
@login_required
def index():
    return render_template('index.html')

@app.route('/login', methods=['GET','POST'])
def login():
    if request.method == 'POST':
        username = request.form['username']
        password = request.form['password']
        user = User.query.filter_by(username=username).first()
        if user and user.check_password(password):
            login_user(user)
            return redirect(url_for('index'))
        flash('Usuario o contraseña incorrectos')
    return render_template('login.html')

@app.route('/logout')
@login_required
def logout():
    logout_user()
    return redirect(url_for('login'))

from werkzeug.security import generate_password_hash, check_password_hash
from flask_login import LoginManager, login_user, login_required, logout_user, current_user

login_manager = LoginManager(app)
login_manager.login_view = "login"

@login_manager.user_loader
def load_user(user_id):
    return Usuario.query.get(int(user_id))

from flask_login import login_required, current_user

@app.route("/dashboard")
@login_required
def dashboard():
    return render_template("dashboard.html")

# ---------- Clientes y Vehículos ----------
@app.route('/clientes')
@login_required
def clientes():
    items = Client.query.all()
    return render_template('clientes.html', clientes=items)

@app.route('/clientes/nuevo', methods=['GET','POST'])
@login_required
def nuevo_cliente():
    if request.method == 'POST':
        c = Client(nombre=request.form['nombre'], telefono=request.form.get('telefono'))
        db.session.add(c)
        db.session.commit()
        return redirect(url_for('clientes'))
    return render_template('nuevo_cliente.html')

# ---------- Productos (inventario) ----------
@app.route('/productos')
@login_required
def productos():
    items = Product.query.all()
    return render_template('productos.html', productos=items)

@app.route('/productos/nuevo', methods=['GET','POST'])
@login_required
def nuevo_producto():
    if request.method == 'POST':
        p = Product(sku=request.form.get('sku'), nombre=request.form['nombre'], precio=float(request.form.get('precio',0)), stock=int(request.form.get('stock',0)))
        db.session.add(p)
        db.session.commit()
        return redirect(url_for('productos'))
    return render_template('nuevo_producto.html')

# ---------- POS simple ----------
@app.route('/pos')
@login_required
def pos():
    productos = Product.query.filter(Product.stock>0).all()
    return render_template('pos.html', productos=productos)

@app.route("/ventas/add", methods=["POST"])
def ventas_add():
    venta = Venta(
        cliente_id=request.form["cliente_id"],
        total=0  # se recalcula
    )
    db.session.add(venta)
    db.session.commit()

    productos_ids = request.form.getlist("producto_id")
    cantidades = request.form.getlist("cantidad")
    precios = request.form.getlist("precio_unitario")

    total_venta = 0

    for pid, cant, precio in zip(productos_ids, cantidades, precios):
        if pid:
            detalle = VentaDetalle(
                venta_id=venta.id,
                producto_id=int(pid),
                cantidad=int(cant),
                precio_unitario=float(precio)
            )
            db.session.add(detalle)

            # Actualizar stock automáticamente
            producto = Producto.query.get(int(pid))
            producto.stock -= int(cant)
            if producto.stock < 0:
                producto.stock = 0  # prevenir stock negativo
            total_venta += int(cant) * float(precio)
    venta.total = total_venta
    db.session.commit()

    return redirect(url_for("ventas"))

@app.route('/pos/checkout', methods=['POST'])
@login_required
def pos_checkout():
    data = request.json
    items = data.get('items', [])
    total = 0
    sale = Sale(user_id=current_user.id)
    db.session.add(sale)
    db.session.commit()
    for it in items:
        prod = Product.query.get(it['product_id'])
        qty = int(it['cantidad'])
        if prod.stock < qty:
            db.session.rollback()
            return jsonify({'error': f'Stock insuficiente para {prod.nombre}'}), 400
        prod.stock -= qty
        line_total = prod.precio * qty
        total += line_total
        si = SaleItem(sale_id=sale.id, product_id=prod.id, cantidad=qty, precio_unitario=prod.precio)
        db.session.add(si)
    sale.total = total
    db.session.commit()
    return jsonify({'ok': True, 'sale_id': sale.id})

class VentaDetalle(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    venta_id = db.Column(db.Integer, db.ForeignKey("venta.id"))
    producto_id = db.Column(db.Integer, db.ForeignKey("producto.id"))
    cantidad = db.Column(db.Integer)
    precio_unitario = db.Column(db.Float)

    venta = db.relationship("Venta", backref="detalles")
    producto = db.relationship("Producto")

# ---------- Taller: nueva orden ----------
@app.route('/taller/nueva', methods=['GET','POST'])
@login_required
def nueva_orden():
    if request.method == 'POST':
        client_id = int(request.form['client_id'])
        vehicle_id = int(request.form['vehicle_id'])
        so = ServiceOrder(client_id=client_id, vehicle_id=vehicle_id)
        db.session.add(so)
        db.session.commit()
        return redirect(url_for('ver_orden', order_id=so.id))
    clients = Client.query.all()
    vehicles = Vehicle.query.all()
    return render_template('nueva_orden.html', clients=clients, vehicles=vehicles)

class Orden(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    vehiculo_id = db.Column(db.Integer, db.ForeignKey("vehiculo.id"))
    descripcion = db.Column(db.Text)
    estado = db.Column(db.String(50))
    costo_estimado = db.Column(db.Float, default=0)  # mano de obra
    observaciones = db.Column(db.Text)
    fecha = db.Column(db.DateTime, default=datetime.utcnow)

    vehiculo = db.relationship("Vehiculo", backref="ordenes")

    @property
    def total(self):
        total_refacciones = sum(d.cantidad * d.precio_unitario for d in self.detalles)
        return (self.costo_estimado or 0) + total_refacciones

@app.route('/taller/<int:order_id>', methods=['GET','POST'])
@login_required
def ver_orden(order_id):
    so = ServiceOrder.query.get_or_404(order_id)
    products = Product.query.filter(Product.stock>0).all()
    if request.method == 'POST':
        # ejemplo: agregar mano de obra o producto
        if request.form.get('tipo') == 'mano':
            desc = request.form['descripcion']
            precio = float(request.form['precio'])
            si = ServiceItem(service_order_id=so.id, descripcion=desc, precio=precio)
            so.total_mano_obra += precio
            db.session.add(si)
        else:
            pid = int(request.form['product_id']); qty = int(request.form['cantidad'])
            prod = Product.query.get(pid)
            if prod.stock < qty:
                flash('Stock insuficiente')
            else:
                prod.stock -= qty
                sp = ServiceProduct(service_order_id=so.id, product_id=pid, cantidad=qty, precio_unitario=prod.precio)
                so.total_refacciones += prod.precio * qty
                db.session.add(sp)
        so.total = so.total_mano_obra + so.total_refacciones
        db.session.commit()
        return redirect(url_for('ver_orden', order_id=order_id))
    return render_template('ver_orden.html', so=so, products=products)

@app.route("/ordenes/add", methods=["GET", "POST"])
def ordenes_add():
    vehiculos = Vehiculo.query.all()
    productos = Producto.query.all()
    if request.method == "POST":
        orden = Orden(
            vehiculo_id=request.form["vehiculo_id"],
            descripcion=request.form["descripcion"],
            estado=request.form["estado"],
            costo_estimado=request.form["costo_estimado"] or 0,
            observaciones=request.form["observaciones"]
        )
        db.session.add(orden)
        db.session.commit()

        # Guardar refacciones
        productos_ids = request.form.getlist("producto_id")
        cantidades = request.form.getlist("cantidad")
        precios = request.form.getlist("precio_unitario")

        for pid, cant, precio in zip(productos_ids, cantidades, precios):
            if pid:
                detalle = OrdenDetalle(
                    orden_id=orden.id,
                    producto_id=int(pid),
                    cantidad=int(cant),
                    precio_unitario=float(precio)
                )
                db.session.add(detalle)
        db.session.commit()

        return redirect(url_for("ordenes"))

    return render_template("ordenes_form.html", vehiculos=vehiculos, productos=productos)
class OrdenDetalle(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    orden_id = db.Column(db.Integer, db.ForeignKey("orden.id"))
    producto_id = db.Column(db.Integer, db.ForeignKey("producto.id"))
    cantidad = db.Column(db.Integer, default=1)
    precio_unitario = db.Column(db.Float)

    orden = db.relationship("Orden", backref="detalles")
    producto = db.relationship("Producto")

# ---------- Inicializar DB (útil la primera vez) ----------
@app.cli.command('initdb')
def initdb():
    db.create_all()
    # crear roles y un admin de ejemplo
    if not Role.query.filter_by(name='admin').first():
        r = Role(name='admin'); db.session.add(r); db.session.commit()
    if not User.query.filter_by(username='admin').first():
        u = User(username='admin', role_id=Role.query.filter_by(name='admin').first().id)
        u.set_password('admin')
        db.session.add(u)
        db.session.commit()
    print('DB inicializada')

if __name__ == '__main__':
    app.run(debug=True)

class Rol(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    nombre = db.Column(db.String(50), unique=True)
    usuarios = db.relationship("Usuario", backref="rol")

class Usuario(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    nombre = db.Column(db.String(50))
    email = db.Column(db.String(100), unique=True)
    password = db.Column(db.String(200))  # hash de contraseña
    rol_id = db.Column(db.Integer, db.ForeignKey("rol.id"))

@app.route("/usuarios")
@login_required
def listar_usuarios():
    if current_user.rol.nombre != "Administrador":
        return "Acceso denegado", 403
    usuarios = Usuario.query.all()
    return render_template("usuarios.html", usuarios=usuarios)

@app.route("/usuarios/delete/<int:id>")
@login_required
def eliminar_usuario(id):
    if current_user.rol.nombre != "Administrador":
        return "Acceso denegado", 403
    u = Usuario.query.get_or_404(id)
    db.session.delete(u)
    db.session.commit()
    return redirect(url_for("listar_usuarios"))



# generar reporte en PDF

from flask import Blueprint, Response
from reportlab.lib.pagesizes import letter
from reportlab.pdfgen import canvas
import io

bp_reportes = Blueprint("reportes", __name__)

@bp_reportes.route("/reportes/ordenes/pdf")
def reporte_ordenes_pdf():
    # Crear buffer en memoria
    buffer = io.BytesIO()
    p = canvas.Canvas(buffer, pagesize=letter)

    p.setFont("Helvetica-Bold", 14)
    p.drawString(200, 750, "Reporte de Órdenes de Taller")

    # Encabezados
    p.setFont("Helvetica-Bold", 10)
    p.drawString(50, 720, "ID")
    p.drawString(100, 720, "Cliente")
    p.drawString(200, 720, "Vehículo")
    p.drawString(350, 720, "Fecha")
    p.drawString(430, 720, "Estado")
    p.drawString(500, 720, "Costo")

    # Datos
    y = 700
    p.setFont("Helvetica", 9)
    ordenes = Orden.query.all()  # Ejemplo, ajusta según tu ORM
    for orden in ordenes:
        p.drawString(50, y, str(orden.id))
        p.drawString(100, y, orden.cliente.nombre)
        p.drawString(200, y, f"{orden.vehiculo.marca} {orden.vehiculo.modelo}")
        p.drawString(350, y, str(orden.fecha))
        p.drawString(430, y, orden.estado)
        p.drawString(500, y, f"${orden.costo}")
        y -= 20
        if y < 50:  # Salto de página
            p.showPage()
            y = 750

    p.save()
    buffer.seek(0)
    return Response(buffer, mimetype='application/pdf',
                    headers={"Content-Disposition": "attachment;filename=reporte_ordenes.pdf"})

@bp_reportes.route("/reportes/ordenes/pdf")
def reporte_ordenes_pdf():
    buffer = io.BytesIO()
    p = canvas.Canvas(buffer, pagesize=letter)

    # Título
    p.setFont("Helvetica-Bold", 14)
    p.drawString(180, 750, "Reporte de Órdenes de Taller")

    # Encabezados tabla
    p.setFont("Helvetica-Bold", 10)
    p.drawString(50, 720, "ID")
    p.drawString(100, 720, "Cliente")
    p.drawString(200, 720, "Vehículo")
    p.drawString(350, 720, "Fecha")
    p.drawString(430, 720, "Estado")
    p.drawString(500, 720, "Costo")

    # Datos de las órdenes
    y = 700
    p.setFont("Helvetica", 9)
    ordenes = Orden.query.all()

    total_general = 0
    contador_estados = {"pendiente": 0, "en_proceso": 0, "completada": 0}

    for orden in ordenes:
        p.drawString(50, y, str(orden.id))
        p.drawString(100, y, orden.cliente.nombre)
        p.drawString(200, y, f"{orden.vehiculo.marca} {orden.vehiculo.modelo}")
        p.drawString(350, y, str(orden.fecha))
        p.drawString(430, y, orden.estado)
        p.drawString(500, y, f"${orden.costo}")
        
        # Acumular estadísticas
        total_general += orden.costo
        if orden.estado in contador_estados:
            contador_estados[orden.estado] += 1
        
        y -= 20
        if y < 80:  # Salto de página si no hay espacio
            p.showPage()
            y = 750

    # Resumen
    p.setFont("Helvetica-Bold", 12)
    p.drawString(50, y-20, "Resumen del Reporte:")

    p.setFont("Helvetica", 10)
    p.drawString(70, y-40, f"Total de órdenes: {len(ordenes)}")
    p.drawString(70, y-60, f"Pendientes: {contador_estados['pendiente']}")
    p.drawString(70, y-80, f"En proceso: {contador_estados['en_proceso']}")
    p.drawString(70, y-100, f"Completadas: {contador_estados['completada']}")
    p.drawString(70, y-120, f"Monto total facturado: ${total_general}")

    p.save()
    buffer.seek(0)
    return Response(buffer, mimetype='application/pdf',
                    headers={"Content-Disposition": "attachment;filename=reporte_ordenes.pdf"}) 

