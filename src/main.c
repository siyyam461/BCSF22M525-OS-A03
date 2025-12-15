#include "shell.h"

int main() {
    char* cmdline;
    char** arglist;

    while ((cmdline = read_cmd(PROMPT, stdin)) != NULL) {
        if ((arglist = tokenize(cmdline)) != NULL) {
            execute(arglist);

            // Free the memory allocated by tokenize()
            for (int i = 0; arglist[i] != NULL; i++) {
                free(arglist[i]);
            }
            free(arglist);
        }
        free(cmdline);
    }
/* handle builtin 'exit' */
if (arglist[0] != NULL && strcmp(arglist[0], "exit") == 0) {
    /* free any allocated resources if needed (arglist etc.) */
    /* If your shell stores memory in arglist, free it appropriately here. */
    exit(0);
}

    printf("\nShell exited.\n");
    return 0;
}
