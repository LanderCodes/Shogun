#ifndef SHOGUN_ONLINE_SERVER_H
#define SHOGUN_ONLINE_SERVER_H

typedef struct OnlineServer OnlineServer;

OnlineServer *online_server_create(int port, const char *token);
void online_server_loop(OnlineServer *server, const volatile int *stop);
void online_server_destroy(OnlineServer *server);
int online_server_run(int port);

#endif
