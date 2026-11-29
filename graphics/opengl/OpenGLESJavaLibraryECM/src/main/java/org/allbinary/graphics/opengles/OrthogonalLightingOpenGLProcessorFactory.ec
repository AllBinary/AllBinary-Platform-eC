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
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullOpenGLProcessorFactory"
import "OpenGLProcessor"

public class OrthogonalLightingOpenGLProcessorFactory : JObject
{
public:
   OpenGLProcessor sceneLightingOrthogonalModeOpenGLProcessor;
   OpenGLProcessor sceneLightsOrthogonalModeOpenGLProcessor;

   void jfields_OrthogonalLightingOpenGLProcessorFactory()
   {
    this.sceneLightingOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.sceneLightsOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
   }

   OrthogonalLightingOpenGLProcessorFactory jinit_OrthogonalLightingOpenGLProcessorFactory_0()
   {
      jinit_JObject_0();
      jfields_OrthogonalLightingOpenGLProcessorFactory();
      return this;
   }
};

OrthogonalLightingOpenGLProcessorFactory OrthogonalLightingOpenGLProcessorFactory_instance;

void OrthogonalLightingOpenGLProcessorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OrthogonalLightingOpenGLProcessorFactory_instance = (OrthogonalLightingOpenGLProcessorFactory { }).jinit_OrthogonalLightingOpenGLProcessorFactory_0();
}

OrthogonalLightingOpenGLProcessorFactory OrthogonalLightingOpenGLProcessorFactory_getInstance()
{
        return (OrthogonalLightingOpenGLProcessorFactory_jclinit(), OrthogonalLightingOpenGLProcessorFactory_instance);
}


