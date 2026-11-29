/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.renderer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class RendererStrings : JObject
{
public:
   JString ON_SURFACE_CREATED;
   JString ON_SURFACE_CHANGED;
   JString ON_DRAW_FRAME;
   JString ON_DRAW_FRAME_THREED;
   JString ON_DRAW_FRAME_2D;

   void jfields_RendererStrings()
   {
    this.ON_SURFACE_CREATED = JR_lit("onSurfaceCreated");
    this.ON_SURFACE_CHANGED = JR_lit("onSurfaceChanged");
    this.ON_DRAW_FRAME = JR_lit("onDrawFrame");
    this.ON_DRAW_FRAME_THREED = JR_lit("onDrawFrameThreed");
    this.ON_DRAW_FRAME_2D = JR_lit("onDrawFrame2d");
   }

   RendererStrings jinit_RendererStrings_0()
   {
      jinit_JObject_0();
      jfields_RendererStrings();
      return this;
   }
};

RendererStrings RendererStrings_instance;

void RendererStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RendererStrings_instance = (RendererStrings { }).jinit_RendererStrings_0();
}

RendererStrings RendererStrings_getInstance()
{
        return (RendererStrings_jclinit(), RendererStrings_instance);
}


