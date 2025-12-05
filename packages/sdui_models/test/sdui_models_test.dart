import 'package:flutter_test/flutter_test.dart';
import 'package:sdui_models/sdui_models.dart';

void main() {
  group('ComponentData', () {
    test('should serialize and deserialize correctly', () {
      final component = ComponentData(
        id: 'test_1',
        type: 'text',
        props: {'text': 'Hello'},
        children: [
          ComponentData(
            id: 'child_1',
            type: 'text',
            props: {'text': 'World'},
          ),
        ],
      );

      final json = component.toJson();
      final restored = ComponentData.fromJson(json);

      expect(restored.id, 'test_1');
      expect(restored.type, 'text');
      expect(restored.props['text'], 'Hello');
      expect(restored.children?.length, 1);
      expect(restored.children?.first.id, 'child_1');
    });
  });

  group('ActionData', () {
    test('should serialize and deserialize correctly', () {
      final action = ActionData(
        type: 'navigate',
        payload: {'destination': '/home'},
      );

      final json = action.toJson();
      final restored = ActionData.fromJson(json);

      expect(restored.type, 'navigate');
      expect(restored.payload['destination'], '/home');
    });
  });

  group('ActionBinding', () {
    test('should serialize and deserialize correctly', () {
      final binding = ActionBinding(
        trigger: 'onTap',
        action: ActionData(
          type: 'navigate',
          payload: {'destination': '/home'},
        ),
      );

      final json = binding.toJson();
      final restored = ActionBinding.fromJson(json);

      expect(restored.trigger, 'onTap');
      expect(restored.action.type, 'navigate');
    });
  });

  group('ScreenConfig', () {
    test('should serialize and deserialize correctly', () {
      final config = ScreenConfig(
        screenId: 'home_v1',
        tenantId: 'tenant_123',
        components: [
          ComponentData(
            id: 'comp_1',
            type: 'text',
            props: {'text': 'Hello'},
          ),
        ],
        version: '1.0',
        createdAt: DateTime(2025, 1, 15),
        updatedAt: DateTime(2025, 1, 16),
      );

      final json = config.toJson();
      final restored = ScreenConfig.fromJson(json);

      expect(restored.screenId, 'home_v1');
      expect(restored.tenantId, 'tenant_123');
      expect(restored.version, '1.0');
      expect(restored.components.length, 1);
      expect(restored.components.first.id, 'comp_1');
    });
  });
}
