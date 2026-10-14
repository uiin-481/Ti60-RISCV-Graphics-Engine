#ifndef SOFTWARE_RENDER_H
#define SOFTWARE_RENDER_H
#include "scene.h"
/* Same ordered RGB565 COPY/KEY/ALPHA/KEY_ALPHA semantics as scene_engine.
 * No hardware drawing calls. Target and sources must not alias. */
int software_render(const engine_scene_t *scene);
#endif
