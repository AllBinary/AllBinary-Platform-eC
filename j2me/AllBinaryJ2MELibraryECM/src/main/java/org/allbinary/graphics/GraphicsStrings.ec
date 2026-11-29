/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GraphicsStrings : JObject
{
public:
   JString ANIMATION;
   JString ANGLE;
   JString MOVEMENT_ANGLE;
   JString ROTATION;
   JString OPACITY;
   JString HTML;
   JString WIDTH;
   JString HEIGHT;

   void jfields_GraphicsStrings()
   {
    this.ANIMATION = JR_lit("animation");
    this.ANGLE = JR_lit("angle");
    this.MOVEMENT_ANGLE = JR_lit("movement_angle");
    this.ROTATION = JR_lit("rotation");
    this.OPACITY = JR_lit("opacity");
    this.HTML = JR_lit("HTML");
    this.WIDTH = JR_lit("width");
    this.HEIGHT = JR_lit("height");
   }

   GraphicsStrings jinit_GraphicsStrings_0()
   {
      jinit_JObject_0();
      jfields_GraphicsStrings();
      return this;
   }
};

GraphicsStrings GraphicsStrings_instance;

void GraphicsStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GraphicsStrings_instance = (GraphicsStrings { }).jinit_GraphicsStrings_0();
}

GraphicsStrings GraphicsStrings_getInstance()
{
        return (GraphicsStrings_jclinit(), GraphicsStrings_instance);
}


