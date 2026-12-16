part of 'reactive_web.dart';

void Function()? _prepareInputUpdate(web.Element current, web.Element next) {
  final change = _stateChanges[current.id];
  switch (current.localName) {
    case "input":
      final input = current as web.HTMLInputElement;
      final target = next as web.HTMLInputElement;
      final typeChanged = input.type != target.type;
      final valueChanged =
          typeChanged ||
          input.getAttribute("value") != target.getAttribute("value");
      final checkedChanged =
          typeChanged || input.defaultChecked != target.defaultChecked;
      if (!valueChanged && !checkedChanged) return null;
      final value = target.value;
      final checked = target.defaultChecked;
      return () {
        if (valueChanged) {
          change?.value = null;
          if (input.type != "file" && input.value != value) {
            input.value = value;
          }
        }
        if (checkedChanged) {
          change?.checked = null;
          if (input.checked != checked) {
            input.checked = checked;
          }
        }
      };
    case "textarea":
      final input = current as web.HTMLTextAreaElement;
      final target = next as web.HTMLTextAreaElement;
      if (input.defaultValue == target.defaultValue) return null;
      final value = target.value;
      return () {
        change?.value = null;
        if (input.value != value) {
          input.value = value;
        }
      };
    case "select":
      final input = current as web.HTMLSelectElement;
      final target = next as web.HTMLSelectElement;
      final before = _selectedOptions(input, declared: true);
      final after = _selectedOptions(target, declared: true);
      final changed =
          input.multiple != target.multiple ||
          before.length != after.length ||
          !before.containsAll(after);
      final selected = _selectedOptions(changed ? target : input);
      return () {
        if (changed) {
          change?.value = null;
        }
        _restoreSelection(input, selected);
      };
    default:
      return null;
  }
}

List<(String, int)> _optionKeys(web.HTMLSelectElement input) {
  final counts = <String, int>{};
  final keys = <(String, int)>[];
  for (int i = 0; i < input.length; i++) {
    final value = input.item(i)!.value;
    final count = counts[value] ?? 0;
    keys.add((value, count));
    counts[value] = count + 1;
  }
  return keys;
}

Set<(String, int)> _selectedOptions(
  web.HTMLSelectElement input, {
  bool declared = false,
}) {
  final keys = _optionKeys(input);
  final selected = <(String, int)>{};
  for (int i = 0; i < keys.length; i++) {
    final option = input.item(i)!;
    if (declared ? option.defaultSelected : option.selected) {
      selected.add(keys[i]);
    }
  }
  return selected;
}

void _restoreSelection(
  web.HTMLSelectElement input,
  Set<(String, int)> selected,
) {
  final keys = _optionKeys(input);
  if (!input.multiple) {
    final index = keys.indexWhere(selected.contains);
    if (index == -1 && selected.isNotEmpty) return;
    if (input.selectedIndex != index) {
      input.selectedIndex = index;
    }
    return;
  }
  for (int i = 0; i < keys.length; i++) {
    final option = input.item(i)!;
    final value = selected.contains(keys[i]);
    if (option.selected != value) {
      option.selected = value;
    }
  }
}
