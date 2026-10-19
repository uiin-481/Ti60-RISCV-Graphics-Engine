#ifndef SOFTWARE_RENDER_H
#define SOFTWARE_RENDER_H
#include "scene.h"
/* Same ordered RGB565 COPY/KEY/ALPHA/KEY_ALPHA semantics as scene_engine.
 * No hardware drawing calls. Target and sources must not alias. */
int software_render(const engine_scene_t *scene);
int software_rectangle(unsigned op,const engine_surface_t *target,int x,int y,
                       const engine_surface_t *source,unsigned width,unsigned height,
                       uint16_t color,uint16_t key,uint8_t alpha,unsigned key_enable);
#endif
