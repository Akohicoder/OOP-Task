abstract class Logger {
  void log(String message);
}

class ConsoleLogger extends Logger {
  @override
  void log(String message) {
    print("Console: $message");
  }
}

class FileLogger extends Logger {
  @override
  void log(String message) {
    print("Writing to file: $message");
  }
}

void logMessage(Logger logger, String msg) {
  logger.log(msg);
}

void main() {
  Logger console = ConsoleLogger();
  Logger file = FileLogger();

  logMessage(console, "INFO message");
  logMessage(file, "ERROR message");
}
