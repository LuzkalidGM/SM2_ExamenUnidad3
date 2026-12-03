import 'package:flutter_test/flutter_test.dart';
import 'package:gameon/features/perfil/services/auth_form_validators.dart';

void main() {
  group('Examen Unidad III - Autenticación GameOn', () {
    test('Rechaza un correo sin dominio', () {
      expect(AuthFormValidators.correo('deportista@'), 'Correo inválido');
    });

    test('Acepta una contraseña de exactamente seis caracteres', () {
      expect(AuthFormValidators.contrasena('123456'), isNull);
    });

    test('Detecta diferencias entre las contraseñas', () {
      expect(
        AuthFormValidators.confirmarContrasena('clave-segurA', 'clave-segura'),
        'Las contraseñas no coinciden',
      );
    });
  });
}
