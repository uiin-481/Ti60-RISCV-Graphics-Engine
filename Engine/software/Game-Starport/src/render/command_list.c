#include "sp/render.h"

sp_render_status sp_render_list_init(sp_render_list *list,
                                     sp_render_command *storage,
                                     size_t capacity)
{
    if (list == NULL) {
        return SP_RENDER_INVALID_ARGUMENT;
    }
    list->commands = storage;
    list->capacity = capacity;
    list->count = 0;
    list->sprites = 0;
    list->status = SP_RENDER_OK;
    list->on_append = NULL;
    list->on_append_user = NULL;
    if ((capacity != 0 && storage == NULL) ||
        capacity > SIZE_MAX / sizeof(*storage)) {
        list->commands = NULL;
        list->capacity = 0;
        list->status = SP_RENDER_INVALID_ARGUMENT;
    }
    return list->status;
}

void sp_render_list_reset(sp_render_list *list)
{
    if (list != NULL) {
        list->count = 0;
        list->sprites = 0;
        list->status = SP_RENDER_OK;
    }
}

SP_HOT_RENDER sp_render_status sp_render_list_append(sp_render_list *list,
                                       const sp_render_command *command)
{
    if (list == NULL) {
        return SP_RENDER_INVALID_ARGUMENT;
    }
    if (list->status != SP_RENDER_OK) {
        return list->status;
    }
    if (command == NULL || list->count > list->capacity ||
        list->capacity > SIZE_MAX / sizeof(*list->commands) ||
        (list->capacity != 0 && list->commands == NULL)) {
        list->status = SP_RENDER_INVALID_ARGUMENT;
        return list->status;
    }
    if (list->count == list->capacity) {
        list->status = SP_RENDER_CAPACITY;
        return list->status;
    }
    list->commands[list->count] = *command;
    if (list->on_append != NULL &&
        list->on_append(command, list->count, list->on_append_user) != 0) {
        list->status = SP_RENDER_INVALID_ARGUMENT;
        return list->status;
    }
    ++list->count;
    if (command->op == SP_RENDER_KEY || command->op == SP_RENDER_ALPHA) ++list->sprites;
    return SP_RENDER_OK;
}
