import 'dart:math' as math;

/// [🇬🇧] Collision geometry shape for a [PhysicsBody].
///
/// [🇹🇷] Bir [PhysicsBody] nesnesinin çarpışma geometrisi şeklidir.
///
/// [🇮🇳] [PhysicsBody] के लिए टकराव ज्यामिति आकार है।
///
/// Example:
/// ```dart
/// PhysicsBody(x: 0, y: 0, shape: PhysicsShape.rectangle)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
enum PhysicsShape { rectangle, circle }

/// [🇬🇧] Rigid 2D body simulated inside a [PhysicsWorld] with velocity, mass, bounce, and friction.
///
/// [🇹🇷] [PhysicsWorld] içinde hız, kütle, sekme ve sürtünmeyle simüle edilen 2B katı cisimdir.
///
/// [🇮🇳] [PhysicsWorld] के भीतर वेग, द्रव्यमान, उछाल और घर्षण के साथ सिम्युलेट किया गया 2D पिंड है।
///
/// Example:
/// ```dart
/// final ball = PhysicsBody.circle(x: 100, y: 50, radius: 16);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class PhysicsBody {
  double x;
  double y;
  double velocityX;
  double velocityY;
  double accelerationX;
  double accelerationY;
  double gravity;
  double bounce;
  double friction;
  double drag;
  final double width;
  final double height;
  final double mass;
  final bool fixed;
  final bool solid;
  final PhysicsShape shape;
  final String? id;
  PhysicsBody({
    this.id,
    required this.x,
    required this.y,
    this.width = 40,
    this.height = 40,
    this.velocityX = 0,
    this.velocityY = 0,
    this.accelerationX = 0,
    this.accelerationY = 0,
    this.gravity = 1,
    this.bounce = 0.3,
    this.friction = 0.4,
    this.drag = 0,
    this.mass = 1,
    this.fixed = false,
    this.solid = true,
    this.shape = PhysicsShape.rectangle,
  });
  factory PhysicsBody.circle({
    String? id,
    required double x,
    required double y,
    required double radius,
    double gravity = 1,
    double bounce = 0.3,
    double friction = 0.4,
    double drag = 0,
    double mass = 1,
    bool fixed = false,
    bool solid = true,
    double velocityX = 0,
    double velocityY = 0,
  }) {
    return PhysicsBody(
      id: id,
      x: x,
      y: y,
      width: radius * 2,
      height: radius * 2,
      shape: PhysicsShape.circle,
      gravity: gravity,
      bounce: bounce,
      friction: friction,
      drag: drag,
      mass: mass,
      fixed: fixed,
      solid: solid,
      velocityX: velocityX,
      velocityY: velocityY,
    );
  }
  double get radius => width / 2;
  double get left => x - width / 2;
  double get right => x + width / 2;
  double get top => y - height / 2;
  double get bottom => y + height / 2;
  double get inverseMass => fixed ? 0 : 1 / mass;
  double get speed {
    return math.sqrt(velocityX * velocityX + velocityY * velocityY);
  }

  void moveTo(double x, double y) {
    this.x = x;
    this.y = y;
  }

  void setVelocity(double x, double y) {
    if (fixed) return;
    velocityX = x;
    velocityY = y;
  }

  void push(double x, double y) {
    if (fixed) return;
    velocityX += x;
    velocityY += y;
  }

  void applyForce(double x, double y) {
    if (fixed) return;
    accelerationX += x * inverseMass;
    accelerationY += y * inverseMass;
  }

  void stop() {
    velocityX = 0;
    velocityY = 0;
    accelerationX = 0;
    accelerationY = 0;
  }

  bool contains(double px, double py) {
    if (shape == PhysicsShape.circle) {
      final dx = px - x;
      final dy = py - y;
      return dx * dx + dy * dy <= radius * radius;
    }
    return px >= left && px <= right && py >= top && py <= bottom;
  }
}

/// [🇬🇧] Contact data reported when two [PhysicsBody] objects collide in [PhysicsWorld].
///
/// [🇹🇷] [PhysicsWorld] içinde iki [PhysicsBody] çarpıştığında bildirilen temas bilgisidir.
///
/// [🇮🇳] [PhysicsWorld] में दो [PhysicsBody] के टकराने पर दी जाने वाली संपर्क जानकारी है।
///
/// Example:
/// ```dart
/// PhysicsWorld(onCollision: (c) => print(c.depth));
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class PhysicsCollision {
  final PhysicsBody first;
  final PhysicsBody second;
  final double normalX;
  final double normalY;
  final double depth;
  const PhysicsCollision({
    required this.first,
    required this.second,
    required this.normalX,
    required this.normalY,
    required this.depth,
  });
}

typedef _Contact = ({double x, double y, double depth});

/// [🇬🇧] Lightweight 2D physics simulation managing gravity, boundaries, and body collisions.
///
/// [🇹🇷] Yer çekimini, sınırları ve cisim çarpışmalarını yöneten hafif 2B fizik simülasyonudur.
///
/// [🇮🇳] गुरुत्वाकर्षण, सीमाओं और पिंड टकराव का प्रबंधन करने वाला हल्का 2D भौतिकी सिमुलेशन है।
///
/// Example:
/// ```dart
/// final world = PhysicsWorld(gravityY: 980);
/// world.step(0.016);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class PhysicsWorld {
  double gravityX;
  double gravityY;
  int collisionIterations;
  final void Function(PhysicsCollision)? onCollision;
  final List<PhysicsBody> _bodies = [];
  final List<PhysicsBody> _sorted = [];
  PhysicsWorld({
    this.gravityX = 0,
    this.gravityY = 980,
    this.collisionIterations = 3,
    this.onCollision,
  });
  Iterable<PhysicsBody> get bodies => _bodies;
  bool add(PhysicsBody body) {
    if (_bodies.contains(body) ||
        !body.mass.isFinite ||
        !body.width.isFinite ||
        !body.height.isFinite ||
        !body.x.isFinite ||
        !body.y.isFinite ||
        body.mass <= 0 ||
        body.width <= 0 ||
        body.height <= 0 ||
        (body.shape == PhysicsShape.circle && body.width != body.height)) {
      return false;
    }
    _bodies.add(body);
    return true;
  }

  bool remove(PhysicsBody body) => _bodies.remove(body);
  void clear() {
    _bodies.clear();
    _sorted.clear();
  }

  PhysicsBody? find(String id) {
    for (final body in _bodies) {
      if (body.id == id) return body;
    }
    return null;
  }

  PhysicsBody? bodyAt(double x, double y) {
    for (final body in _bodies.reversed) {
      if (body.contains(x, y)) return body;
    }
    return null;
  }

  void addBounds({
    required double width,
    required double height,
    double thickness = 100,
    double bounce = 1,
    double friction = 0.4,
  }) {
    if (width <= 0 || height <= 0 || thickness <= 0) return;
    final horizontal = width + thickness * 2;
    final vertical = height + thickness * 2;
    for (final values in [
      (width / 2, -thickness / 2, horizontal, thickness),
      (width / 2, height + thickness / 2, horizontal, thickness),
      (-thickness / 2, height / 2, thickness, vertical),
      (width + thickness / 2, height / 2, thickness, vertical),
    ]) {
      add(
        PhysicsBody(
          x: values.$1,
          y: values.$2,
          width: values.$3,
          height: values.$4,
          fixed: true,
          bounce: bounce,
          friction: friction,
        ),
      );
    }
  }

  void step(double delta) {
    if (!delta.isFinite || delta <= 0) return;
    final dt = math.min(delta, 1 / 30);
    for (final body in _bodies) {
      if (body.fixed) continue;
      body.velocityX += (gravityX * body.gravity + body.accelerationX) * dt;
      body.velocityY += (gravityY * body.gravity + body.accelerationY) * dt;
      final resistance = math.exp(-math.max(0, body.drag) * dt);
      body.velocityX *= resistance;
      body.velocityY *= resistance;
      body.x += body.velocityX * dt;
      body.y += body.velocityY * dt;
      body.accelerationX = 0;
      body.accelerationY = 0;
    }
    _sorted
      ..clear()
      ..addAll(_bodies);
    final collisions = onCollision == null ? null : <PhysicsCollision>[];
    final iterations = collisionIterations.clamp(1, 8).toInt();
    for (int pass = 0; pass < iterations; pass++) {
      _sorted.sort((a, b) => a.left.compareTo(b.left));
      for (int i = 0; i < _sorted.length; i++) {
        final a = _sorted[i];
        for (int j = i + 1; j < _sorted.length; j++) {
          final b = _sorted[j];
          if (b.left >= a.right) break;
          if (a.fixed && b.fixed || b.top >= a.bottom || b.bottom <= a.top) {
            continue;
          }
          final contact = _contact(a, b);
          if (contact == null) continue;
          if (pass == 0) {
            collisions?.add(
              PhysicsCollision(
                first: a,
                second: b,
                normalX: contact.x,
                normalY: contact.y,
                depth: contact.depth,
              ),
            );
          }
          if (a.solid && b.solid) {
            _resolve(a, b, contact);
          }
        }
      }
    }
    if (collisions != null) {
      for (final collision in collisions) {
        onCollision?.call(collision);
      }
    }
  }

  _Contact? _contact(PhysicsBody a, PhysicsBody b) {
    final circleA = a.shape == PhysicsShape.circle;
    final circleB = b.shape == PhysicsShape.circle;
    if (circleA && circleB) {
      return _circleCircle(a, b);
    }
    if (circleA) {
      return _circleRectangle(a, b);
    }
    if (circleB) {
      final contact = _circleRectangle(b, a);
      if (contact == null) return null;
      return (x: -contact.x, y: -contact.y, depth: contact.depth);
    }
    final x = b.x - a.x;
    final y = b.y - a.y;
    final overlapX = (a.width + b.width) / 2 - x.abs();
    final overlapY = (a.height + b.height) / 2 - y.abs();
    if (overlapX <= 0 || overlapY <= 0) return null;
    return overlapX < overlapY
        ? (x: x < 0 ? -1.0 : 1.0, y: 0.0, depth: overlapX)
        : (x: 0.0, y: y < 0 ? -1.0 : 1.0, depth: overlapY);
  }

  _Contact? _circleCircle(PhysicsBody a, PhysicsBody b) {
    final dx = b.x - a.x;
    final dy = b.y - a.y;
    final radius = a.radius + b.radius;
    final distance2 = dx * dx + dy * dy;
    if (distance2 >= radius * radius) return null;
    if (distance2 < 0.000001) {
      return (x: 1.0, y: 0.0, depth: radius);
    }
    final distance = math.sqrt(distance2);
    return (x: dx / distance, y: dy / distance, depth: radius - distance);
  }

  _Contact? _circleRectangle(PhysicsBody circle, PhysicsBody rectangle) {
    final x = circle.x.clamp(rectangle.left, rectangle.right);
    final y = circle.y.clamp(rectangle.top, rectangle.bottom);
    final dx = x - circle.x;
    final dy = y - circle.y;
    final distance2 = dx * dx + dy * dy;
    if (distance2 >= circle.radius * circle.radius) return null;
    if (distance2 > 0.000001) {
      final distance = math.sqrt(distance2);
      return (
        x: dx / distance,
        y: dy / distance,
        depth: circle.radius - distance,
      );
    }
    final distances = [
      circle.x - rectangle.left,
      rectangle.right - circle.x,
      circle.y - rectangle.top,
      rectangle.bottom - circle.y,
    ];
    int index = 0;
    for (int i = 1; i < 4; i++) {
      if (distances[i] < distances[index]) index = i;
    }
    final depth = circle.radius + distances[index];
    return switch (index) {
      0 => (x: 1.0, y: 0.0, depth: depth),
      1 => (x: -1.0, y: 0.0, depth: depth),
      2 => (x: 0.0, y: 1.0, depth: depth),
      _ => (x: 0.0, y: -1.0, depth: depth),
    };
  }

  void _resolve(PhysicsBody a, PhysicsBody b, _Contact contact) {
    final inverse = a.inverseMass + b.inverseMass;
    if (inverse <= 0) return;
    final correction = math.max(contact.depth - 0.01, 0) * 0.8 / inverse;
    a.x -= contact.x * correction * a.inverseMass;
    a.y -= contact.y * correction * a.inverseMass;
    b.x += contact.x * correction * b.inverseMass;
    b.y += contact.y * correction * b.inverseMass;
    final ax = a.fixed ? 0.0 : a.velocityX;
    final ay = a.fixed ? 0.0 : a.velocityY;
    final bx = b.fixed ? 0.0 : b.velocityX;
    final by = b.fixed ? 0.0 : b.velocityY;
    final rvx = bx - ax;
    final rvy = by - ay;
    final normalSpeed = rvx * contact.x + rvy * contact.y;
    if (normalSpeed >= 0) return;
    final bounce = normalSpeed.abs() < 20
        ? 0.0
        : math.min(a.bounce, b.bounce).clamp(0.0, 1.0);
    final impulse = -(1 + bounce) * normalSpeed / inverse;
    final ix = contact.x * impulse;
    final iy = contact.y * impulse;
    a.velocityX -= ix * a.inverseMass;
    a.velocityY -= iy * a.inverseMass;
    b.velocityX += ix * b.inverseMass;
    b.velocityY += iy * b.inverseMass;
    final tx = -contact.y;
    final ty = contact.x;
    final tangentSpeed = rvx * tx + rvy * ty;
    final friction = math.sqrt(a.friction.clamp(0, 1) * b.friction.clamp(0, 1));
    final limit = impulse * friction;
    final tangent = (-tangentSpeed / inverse).clamp(-limit, limit);
    a.velocityX -= tx * tangent * a.inverseMass;
    a.velocityY -= ty * tangent * a.inverseMass;
    b.velocityX += tx * tangent * b.inverseMass;
    b.velocityY += ty * tangent * b.inverseMass;
  }
}
