// sudo apt update
// sudo apt install build-essential gdb manpages-dev -y
// gcc processFork.c -o process

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid;

    pid = fork();

    if (pid < 0)
    {
      perror("Fork failed");
      exit(1);
    }

    else if (pid == 0)
    {
        // child
        printf("Child Process Created.\n");
        printf("Child PID: %d\n", getpid());

        printf("Child process executing ls command:\n");
        execlp("ls", "ls", "-l", NULL);

        perror("Exec failed");
        exit(1);
    }

    else
    {
      // parent
      printf("Parent Process.\n");
      printf("Parent PID: %d\n", getpid());

      wait(NULL);

      printf("Child process completed.\n");
      printf("Parent process resumes execution.\n");
    }

  return 0;
}
