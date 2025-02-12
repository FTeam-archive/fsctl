module include.fsctllib;

enum Task {
    ListFile,
    ListDir
}

enum Opt {
    State
}

class Session {
    Task task;
    string path;
    Opt[] opts;

    this(Task task, string path, Opt[] opts = []) {
        this.task = task;
        this.path = path;
        this.opts = opts;
    }

    int execute() {
        switch (task) {
            case Task.ListFile: {
                return listFile(this.path);
            } break;

            case Task.ListDir: {
                return listDir(this.path);
            } break;

            default: break;
        }

        return 0;
    }
}

int listFile(string file) {
    return 0;    
}

int listDir(string dir) {
    return 0;
}