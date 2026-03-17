import '../../domain/models/environment_model.dart';

class VariableInterpolator {
  static String interpolate(String input, EnvironmentModel? environment) {
    if (environment == null || input.isEmpty) return input;
    
    var output = input;
    // Regex for {{key}}
    final regex = RegExp(r'\{\{(.*?)\}\}');
    
    output = output.replaceAllMapped(regex, (match) {
      final key = match.group(1)?.trim();
      if (key == null) return match.group(0)!;
      
      final variable = environment.variables.cast<EnvironmentVariableModel?>().firstWhere(
        (v) => v!.key == key && v.isEnabled,
        orElse: () => null,
      );
      
      return variable?.value ?? match.group(0)!;
    });
    
    return output;
  }
}
